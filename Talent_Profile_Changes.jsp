<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<meta http-equiv="pragma" content="no-cache" />
<meta http-equiv="expires" content="0" />
<meta http-equiv="cache-control" content="no-cache" />
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

<!-- Select2 CSS -->
<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />

<!-- Select2 JS -->
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

<style>
.searchable-dropdown {
    position: relative;
}

.searchable-dropdown input[type="text"] {
    width: 100%;
    padding: 6px 10px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

.dropdown-list {
    position: absolute;
    width: 100%;
    background: #fff;
    border: 1px solid #ccc;
    max-height: 220px;
    overflow-y: auto;
    display: none;
    z-index: 9999;
}

.dropdown-item {
    padding: 8px 10px;
    cursor: pointer;
}

.dropdown-item:hover {
    background: #f0f0f0;
}


.role-search-dropdown {
    position: relative;
    width: 100%;
}

.role-dropdown-display {
    border: 1px solid #ccc;
    padding: 6px 10px;
    border-radius: 4px;
    background: #fff;
    cursor: pointer;
}

.role-dropdown-list {
    display: none;
    position: absolute;
    width: 100%;
    background: #fff;
    border: 1px solid #ccc;
    border-radius: 4px;
    z-index: 999;
    max-height: 250px;
    overflow: auto;
}

.role-dropdown-search {
    width: 100%;
    padding: 6px;
    border: none;
    border-bottom: 1px solid #eee;
    outline: none;
}

.role-dropdown-options div {
    padding: 6px 10px;
    cursor: pointer;
}

.role-dropdown-options div:hover {
    background: #f2f2f2;
}

.role-hidden-select {
    display: none;
}

</style>



<!-- All Script Code related to this page is available at this page only below -->

<!-- this is first part -->

<div class="col-md-12 col-sd-12 ">
    <div class="card"
         style="border: 1px solid #ccc; padding: 20px; border-radius: 5px;">

        <!-- Clickable Header -->
        <div class="col-md-12 text-muted-1"
             style="cursor:pointer;"
             onclick="toggleTalentProfileSection();">

            <p style="margin-left: 35%; color: #888888; font-size: 16px; position: relative;">
                <b>
                    Insert New Section
                    <span id="tpSectionToggleIcon"
                          class="icon-double-angle-down icon-2x dtlCollg2a"
                          style="position: absolute; right: 10px; top:0;"></span>
                </b>
            </p>
        </div>

        <!-- COLLAPSIBLE CONTENT -->
        <div id="talentProfileSectionBody" style="display:none;">

            <!-- Fields -->
            <div class="row" style="margin-bottom: 2%;">

                <!-- Layout -->
                <div class="col-md-4">
                    <label>
                        <span style="color: red"> * </span>
                        <spring:message
                                code="opm.opmcommonadminutilities.layout"
                                text="Layout"/>
                    </label>
                    <select id="layoutTalentProfile"
                            name="layout"
                            class="form-control"
                            required>
                        <option value="TABLE">TABLE</option>
                        <option value="FORM">FORM</option>
                    </select>
                </div>

                <!-- Approval Type -->
                <div class="col-md-4">
                    <label>
                        <span style="color: red"> * </span>
                        <spring:message
                                code="opm.opmcommonadminutilities.approvalType"
                                text="Approval Type"/>
                    </label>
                    <select id="approvalTypeTalentProfile"
                            name="approvalType"
                            class="form-control"
                            required>
                        <option value="auto">Auto</option>
                        <option value="document">Document</option>
                        <option value="workflow" selected>Workflow</option>
                    </select>
                </div>

                <!-- Name -->
                <div class="col-md-4">
                    <label>
                        <span style="color: red"> * </span>
                        <spring:message
                                code="opm.opmcommonadminutilities.name"
                                text="Name"/>
                    </label>
                    <input type="text"
                           id="nameTalentProfileSection"
                           name="name"
                           class="form-control"
                           maxlength="255"
                           placeholder="Enter name"
                           required/>
                </div>
                <!-- OBJ ID -->
                <%-- <div class="col-md-4">
                    <label>
                        <span style="color: red"> * </span>
                        <spring:message
                                code="opm.opmcommonadminutilities.objId"
                                text="ObjId"/>
                    </label>
                    <input type="text"
                           id="ObjIdTalentProfileSection"
                           name="objid"
                           class="form-control"
                           maxlength="255"
                           placeholder="Enter ObjId"
                           required/>
                </div> --%>
            </div>

            <div class="row" style="margin-bottom: 2%;">
                <div class="col-md-4">
                    <label>
                        <span style="color: red"> * </span>
                        <spring:message
                                code="opm.opmcommonadminutilities.multidata"
                                text="Multidata"/>
                    </label>
                    <select id="multidataTalentProfile"
                            name="multidata"
                            class="form-control"
                            required>
                        <option value="true">True</option>
                        <option value="false">False</option>
                    </select>
                </div>
            </div>

            <hr style="border: 1px solid #ccc; margin: 15px 0;">

            <!-- Save Button -->
            <button onclick="saveTalentProfileSection()"
                    id="saveTalentProfileSectionBtn"
                    type="button"
                    class="btn btn-primary margin-bottom-10">
                <spring:message
                        code="opm.opmcommonadminutilities.save"
                        text="Save"/>
            </button>

        </div>
    </div>
</div>


<!-- Part 2 Started -->

<div class="col-md-12">
	<hr
		style="border: 1px solid #ccc; margin-top: 15px; margin-bottom: 15px;">
</div>


<!-- =========== INSERT NEW FIELD (collapsible) =========== -->
<div class="col-md-12 col-sd-12">
    <div class="card"
         style="border: 1px solid #ccc; padding: 20px; border-radius: 5px;">

        <!-- Clickable Header -->
        <div class="col-md-12 text-muted-1"
             style="cursor:pointer;"
             onclick="toggleInsertFieldSection();">

            <p style="margin-left: 35%; color: #888888; font-size: 16px; position:relative;">
                <b>
                    Insert new Field
                    <span id="insertFieldToggleIcon"
                          class="icon-double-angle-down icon-2x dtlCollg2a"
                          style="position:absolute; right:10px; top:0;"></span>
                </b>
            </p>
        </div>

        <!-- COLLAPSIBLE BODY -->
        <div id="insertFieldSectionBody" style="display:none;">

            <!-- ===================== FORM BODY ===================== -->
            <div class="row" style="margin-bottom: 2%;">
                <%-- <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.section" text="Section" />
                    </label>
                    <select id="sectionTalentProfile" name="section"
                            class="form-control" required>
                        <option value="">-- Select --</option>
                        <c:forEach var="comp" items="${components}">
                            <option value="${comp.objCd}">${comp.name}</option>
                        </c:forEach>
                    </select>
                </div> --%>
                
                <!-- SECTION dropdown with inline search (replace earlier static select) -->
<div class="col-md-4">
    <label>
        <span style="color: red"> * </span>
        <spring:message code="opm.opmcommonadminutilities.section" text="Section" />
    </label>

    <!-- searchable dropdown -->
    <div id="sectionDropdownWrapper" class="searchable-dropdown">

        <!-- visible input (user types here) -->
        <input type="text"
               id="sectionTalentProfileSearch"
               placeholder="Search and select section..."
               autocomplete="off" />

        <!-- hidden actual value (this is submitted to backend) -->
        <input type="hidden" id="sectionTalentProfile" name="section" />

        <!-- dropdown list -->
        <div id="sectionDropdownList" class="dropdown-list">
            <div class="dropdown-item">Loading...</div>
        </div>

    </div>
</div>
                

                <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.name" text="Name" />
                    </label>
                    <input type="text" id="nameTalentProfile" name="name"
                           class="form-control" placeholder="Name" required maxlength="20" />
                </div>

                <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.description" text="Description" />
                    </label>
                    <input type="text" id="descriptionTalentProfile" name="name"
                           class="form-control" placeholder="Description" required
                           maxlength="100" />
                </div>
            </div>

            <!-- Row 2: DataType + Mandatory + EditType -->
            <div class="row" style="margin-bottom: 2%;">
                <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.dataType" text="DataType" />
                    </label>
                    <select id="dataTypeTalentProfile" name="type" class="form-control"
                            required>
                        <option value="SELECT">-- Select --</option>
                        <option value="STRING">Text</option>
                        <option value="DATE">Date</option>
                        <!-- <option value="NUMERIC">Numeric</option> -->
                        <option value="DROPDOWN">Dropdown</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.mandatory" text="Mandatory" />
                    </label>
                    <select id="mandatoryTalentProfile" name="mandatory"
                            class="form-control" required>
                        <option value="Y">Yes</option>
                        <option value="N" selected>No</option>
                    </select>
                </div>

                <%-- <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.editType" text="EditType" />
                    </label>
                    <select id="editTypeTalentProfile" class="form-control" required>
                        <option value="SELECT" selected>--Select--</option>
                        <option value="TEXT">Text</option>
                        <option value="DATE">Date</option>
                    </select>
                </div> --%>
            </div>

            <!-- Row 3: Validation Mandatory -->
            <div class="row" style="margin-bottom: 2%;">
                <%-- <div class="col-md-4">
                    <label> <span style="color: red"> * </span> <spring:message
                            code="opm.opmcommonadminutilities.validationMandatory"
                            text="Validation Mandatory" />
                    </label>
                    <select id="validationMandatoryTalentProfile" name="mandatory"
                            class="form-control" required>
                        <option value="Y">Yes</option>
                        <option value="N" selected>No</option>
                    </select>
                </div> --%>
            </div>

            <!-- Horizontal Line -->
            <hr style="border: 1px solid #ccc; margin: 15px 0;">

            <!-- Save Button -->
            <button onclick="saveTalentProfileDetails()"
                    id="saveTalentProfileDetails" type="button"
                    class="btn btn-primary margin-bottom-10">
                <spring:message code="opm.opmcommonadminutilities.save" text="Save" />
            </button>

            <!-- Hidden Fields -->
            <input type="hidden" id="objectCdTalentProfile" name="objectCd" value="" />
            <input type="hidden" id="objectIdTalentProfile" name="objectId" value="" />
            <input type="hidden" id="dataColumnTalentProfile" name="dataColumn" value="" />

            <!-- Hidden fields storing the dropdown choice when DataType = DROPDOWN -->
            <input type="hidden" id="selectedDropdownAction" value="" /> <!-- 'EXISTING' | 'CREATE' -->
            <input type="hidden" id="selectedDropdownValue" value="" />  <!-- existing id or new name -->

        </div>
    </div>
</div>


<!-- ========================= DROPDOWN-CHOICE MODAL (EXISTING ONLY) ========================= -->
<div class="modal fade" id="dropdownChoiceModal" tabindex="-1" role="dialog" aria-labelledby="dropdownChoiceModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="dropdownChoiceModalLabel">Dropdown: choose Existing</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close" onclick="cancelDropdownChoice();">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>

      <div class="modal-body">
        <p>Please choose an existing dropdown set to attach to this field.</p>

        <div id="existingDropdownDiv" class="form-group" style="margin-top:10px;">
          <label>Existing Dropdown Sets</label>
          <select id="existingDropdownsSelect" class="form-control">
            <option value="">-- Loading... --</option>
          </select>
          <small class="text-muted">Select a predefined dropdown set to attach to this field.</small>
        </div>

      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal" onclick="cancelDropdownChoice();">Cancel</button>
        <button type="button" class="btn btn-primary" id="confirmDropdownChoiceBtn">Confirm</button>
      </div>
    </div>
  </div>
</div>


<div class="col-md-12">
	<hr
		style="border: 1px solid #ccc; margin-top: 15px; margin-bottom: 15px;">
</div>

<!-- third part -->
<div class="col-md-12 col-sd-12">
    <div class="card"
         style="border: 1px solid #ccc; padding: 20px; border-radius: 5px;">

        <!-- Clickable Header -->
        <div class="col-md-12 text-muted-1"
             style="cursor:pointer;"
             onclick="toggleUpdateFieldSection();">

            <p style="margin-left: 40%; color: #888888; font-size: 16px; position:relative;">
                <b>
                    Update Field
                    <span id="updateFieldToggleIcon"
                          class="icon-double-angle-down icon-2x dtlCollg2a"
                          style="position:absolute; right:10px; top:0;"></span>
                </b>
            </p>
        </div>

        <!-- COLLAPSIBLE BODY -->
        <div id="updateFieldSectionBody" style="display:none;">

            <!-- YOUR EXISTING UPDATE FIELD CONTENT (UNCHANGED) -->
            <!-- Name dropdown, Field dropdown, Update button, hidden fields -->
            <!-- Header -->
		<!-- <div class="col-md-12 text-muted-1">
			<p style="margin-left: 40%; color: #888888; font-size: 16px;">
				<b>Update Field</b>
			</p>
		</div> -->

		<!-- Row 1: Select Name (shows all names) -->
		<div class="row" style="margin-bottom: 2%;">

			<!-- Name -->
			<div class="col-md-4">
				<label> <span style="color: red"> * </span> <spring:message
						code="opm.opmcommonadminutilities.name" text="Name" />
				</label> <select id="selectFieldNameTalentProfile" name="selectedName"
					class="form-control" required>
					<option value="">-- Select Name --</option>
					<!-- IMPORTANT -->
					<c:forEach var="comp" items="${components}">
						<option value="${comp.objCd}" data-name="${comp.name}">
							${comp.name}</option>
					</c:forEach>
				</select>
			</div>

			<!-- Field -->
			<div class="col-md-4">
				<label> <span style="color: red"> * </span> <spring:message
						code="opm.opmcommonadminutilities.field" text="Field" />
				</label> <select id="selectFieldObjCdTalentProfile" name="selectedField"
					class="form-control" required disabled>
					<option value="">-- Select Field --</option>
				</select>
			</div>



		</div>

		<!-- Horizontal Line -->
		<hr style="border: 1px solid #ccc; margin: 15px 0;">

		<!-- Row 2: Delete Confirmation -->
		<div class="row" style="margin-bottom: 2%;">
			<div class="col-md-12">
				<button onclick="updateTalentProfileFieldName()"
					id="updateTalentProfileFieldNameBtn" type="button"
					class="btn btn-primary margin-bottom-10">
					<spring:message code="opm.opmcommonadminutilities.update"
						text="Update" />
				</button>
			</div>
		</div>

	</div>

	<!-- Hidden fields (filled dynamically after field selection) -->
	<input type="hidden" id="objectCdTalentProfileUpdate" name="objectCd"
		value="" /> <input type="hidden" id="objectIdTalentProfileUpdate"
		name="objectId" value="" /> <input type="hidden"
		id="currentMandatoryTalentProfileUpdate" value="" />

        </div>
    </div>
</div>



<!-- This is fourth part where we deleting the field or section -->



<div class="col-md-12">
	<hr
		style="border: 1px solid #ccc; margin-top: 15px; margin-bottom: 15px;">
</div>



<!-- ================= DELETE SECTION / FIELD ================= -->


<div class="col-md-12 col-sd-12">
    <div class="card"
         style="border: 1px solid #ccc; padding: 20px; border-radius: 5px;">

        <!-- Clickable Header -->
        <div class="col-md-12 text-muted-1"
             style="cursor:pointer;"
             onclick="toggleDeleteFieldSection();">

            <p style="margin-left: 40%; color: #888888; font-size: 16px; position:relative;">
                <b>
                    Delete Field
                    <span id="deleteFieldToggleIcon"
                          class="icon-double-angle-down icon-2x dtlCollg2a"
                          style="position:absolute; right:10px; top:0;"></span>
                </b>
            </p>
        </div>

        <!-- COLLAPSIBLE BODY -->
        <div id="deleteFieldSectionBody" style="display:none;">

            <!--  YOUR EXISTING DELETE FIELD UI (UNCHANGED) -->
            <!-- Section / Field dropdowns -->
            <!-- Delete button -->
            <!-- Hidden fields -->
            <!-- Header -->
        <!-- <div class="col-md-12 text-muted-1">
            <p style="margin-left: 35%; color: #888888; font-size: 16px;">
                <b>Delete Section / Field</b>
            </p>
        </div> -->

        <!-- Delete Option -->
        <div class="row" style="margin-bottom: 2%;">
            <div class="col-md-4">
                <label>
                    <span style="color:red">*</span>
                    Delete Option
                </label>
                <select id="deleteOptionTalentProfile" class="form-control">
                    <option value="">-- Select Option --</option>
                    <option value="SECTION">Delete Whole Section</option>
                    <option value="FIELD">Delete Particular Field</option>
                </select>
            </div>
        </div>

        <!-- Section -->
        <div class="row" style="margin-bottom: 2%;">
            <div class="col-md-4">
                <label>
                    <span style="color:red">*</span>
                    Section
                </label>
                <select id="deleteSectionObjCd" class="form-control">
                    <option value="">-- Select Section --</option>
                    <c:forEach var="comp" items="${components}">
                        <option value="${comp.objCd}">
                            ${comp.name}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <!-- Field -->
            <div class="col-md-4" id="deleteFieldDiv" style="display:none;">
                <label>
                    <span style="color:red">*</span>
                    Field
                </label>
                <select id="deleteFieldObjCdDropdown"
                        class="form-control"
                        disabled>
                    <option value="">-- Select Field --</option>
                </select>
            </div>
        </div>

        <hr style="border: 1px solid #ccc; margin: 15px 0;">

        <!-- Delete Button -->
        <button type="button"
                class="btn btn-danger"
                onclick="deleteTalentProfileData();">
            Delete
        </button>

        </div>
    </div>
</div>

<%-- <div class="col-md-12 col-sd-12">
    <div class="card"
         style="border: 1px solid #ccc; padding: 20px; border-radius: 5px;">

        <!-- Header -->
        <div class="col-md-12 text-muted-1">
            <p style="margin-left: 35%; color: #888888; font-size: 16px;">
                <b>Delete Section / Field</b>
            </p>
        </div>

        <!-- Delete Option -->
        <div class="row" style="margin-bottom: 2%;">
            <div class="col-md-4">
                <label>
                    <span style="color:red">*</span>
                    Delete Option
                </label>
                <select id="deleteOptionTalentProfile" class="form-control">
                    <option value="">-- Select Option --</option>
                    <option value="SECTION">Delete Whole Section</option>
                    <option value="FIELD">Delete Particular Field</option>
                </select>
            </div>
        </div>

        <!-- Section -->
        <div class="row" style="margin-bottom: 2%;">
            <div class="col-md-4">
                <label>
                    <span style="color:red">*</span>
                    Section
                </label>
                <select id="deleteSectionObjCd" class="form-control">
                    <option value="">-- Select Section --</option>
                    <c:forEach var="comp" items="${components}">
                        <option value="${comp.objCd}">
                            ${comp.name}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <!-- Field -->
            <div class="col-md-4" id="deleteFieldDiv" style="display:none;">
                <label>
                    <span style="color:red">*</span>
                    Field
                </label>
                <select id="deleteFieldObjCdDropdown"
                        class="form-control"
                        disabled>
                    <option value="">-- Select Field --</option>
                </select>
            </div>
        </div>

        <hr style="border: 1px solid #ccc; margin: 15px 0;">

        <!-- Delete Button -->
        <button type="button"
                class="btn btn-danger"
                onclick="deleteTalentProfileData();">
            Delete
        </button>

    </div>
</div> --%>

<!-- Hidden -->
<input type="hidden" id="deleteFieldObjCdHidden" />








<!-- Update Field Name Modal, Basically this part is for pop up screen for update field -->
<div class="modal fade" id="updateFieldNameModal" tabindex="-1"
	role="dialog">
	<div class="modal-dialog" role="document">
		<div class="modal-content">

			<!-- Header -->
			<div class="modal-header">
				<h4 class="modal-title">
					<spring:message code="opm.opmcommonadminutilities.updateFieldName"
						text="Update Field" />
				</h4>
				<button type="button" class="close" data-dismiss="modal">
					<span>&times;</span>
				</button>
			</div>

			<!-- Body -->
			<div class="modal-body">

				<!-- Old Field Name -->
				<div class="form-group">
					<label>Field Name</label> <input type="text"
						id="oldFieldNameDisplay" class="form-control" readonly>
				</div>

				<!-- New Field Name (OPTIONAL) -->
				<%-- <div class="form-group">
					<label> <spring:message
							code="opm.opmcommonadminutilities.newFieldName"
							text="New Field Name" />
					</label> <input type="text" id="newFieldNameInput" class="form-control"
						maxlength="200" placeholder="Enter new field name (optional)">
				</div>  --%>

				<!-- Mandatory (OPTIONAL) -->
				<div class="form-group">
					<label> <spring:message
							code="opm.opmcommonadminutilities.mandatory" text="Mandatory" />
					</label> <select id="updateMandatoryTalentProfile" class="form-control">
						<option value="">-- No Change --</option>
						<option value="Y">Yes</option>
						<option value="N">No</option>
					</select>
				</div>

				<!-- Hidden -->
				<input type="hidden" id="selectedFieldObjCdHidden"> <input
					type="hidden" id="oldFieldNameHidden">

			</div>

			<!-- Footer -->
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-dismiss="modal">
					Cancel</button>

				<button type="button" id="confirmUpdateFieldNameBtn"
					class="btn btn-primary">
					<spring:message code="opm.common.submit" text="Submit" />
				</button>
			</div>

		</div>
	</div>
</div>

<div class="col-md-12">
	<hr
		style="border: 1px solid #ccc; margin-top: 15px; margin-bottom: 15px;">
</div>
<!-- ================= ACCESS ROLE ================= -->
<div class="col-md-12 col-sd-12">
  <div class="card" style="border: 1px solid #ccc; padding: 20px; border-radius: 5px;">

    <!-- Clickable Header -->
    <div class="col-md-12 text-muted-1" style="cursor:pointer;"
         onclick="toggleAccessRoleSection();">
      <p style="margin-left: 40%; color: #888888; font-size: 16px; position:relative;">
        <b>
          Access Role
          <span id="accessRoleToggleIcon"
                class="icon-double-angle-down icon-2x dtlCollg2a"
                style="position:absolute; right:10px; top:0;"></span>
        </b>
      </p>
    </div>

    <!-- COLLAPSIBLE BODY -->
    <div id="accessRoleSectionBody" style="display:none;">

      <!-- Row 1: Choose scope (SECTION / FIELD) -->
      <div class="row" style="margin-bottom: 2%;">
        <div class="col-md-4">
          <label>
            <span style="color:red">*</span>
            Scope
          </label>
          <select id="accessRoleOption" class="form-control">
            <option value="">-- Select Option --</option>
            <option value="SECTION">Whole Section</option>
            <option value="FIELD">Particular Field</option>
          </select>
        </div>
      </div>

      <!-- Row 2: Section + Field (Field shown only for FIELD option) -->
      <div class="row" style="margin-bottom:2%;">
        <div class="col-md-4">
          <label>
            <span style="color:red">*</span>
            Section
          </label>
          <select id="accessRoleSectionSelect" class="form-control">
            <option value="">-- Select Section --</option>
            <c:forEach var="comp" items="${components}">
              <option value="${comp.objCd}">${comp.name}</option>
            </c:forEach>
          </select>
        </div>

        <div class="col-md-4" id="accessRoleFieldDiv" style="display:none;">
          <label>
            <span style="color:red">*</span>
            Field
          </label>
          <select id="accessRoleFieldSelect" class="form-control" disabled>
            <option value="">-- Select Field --</option>
          </select>
        </div>
      </div>

      <!-- Row 3: Roles + Permission -->
      <div class="row" style="margin-bottom:2%;">
        <%-- <div class="col-md-4">
          <label>
            <span style="color:red">*</span>
            Role
          </label>
          <select id="accessRoleSelect" class="form-control">
            <option value="">-- Select Role --</option>
            <c:forEach var="role" items="${roles}">
              <option value="${role.roleCode}">${role.roleName} </option>
            </c:forEach>
          </select>
        </div> --%>
        
        <div class="col-md-4">
    <label>
        <span style="color:red">*</span>
        Role
    </label>

    <div class="role-search-dropdown" id="roleDropdown">

        <div class="role-dropdown-display">-- Select Role --</div>

        <div class="role-dropdown-list">

            <input type="text" class="role-dropdown-search" placeholder="Search role...">

            <select id="accessRoleSelect" class="role-hidden-select">
                <option value="">-- Select Role --</option>
                <c:forEach var="role" items="${roles}">
                    <option value="${role.roleCode}">
                        ${role.roleName}
                    </option>
                </c:forEach>
            </select>

            <div class="role-dropdown-options"></div>

        </div>
    </div>
</div>

        <div class="col-md-4">
          <label>
            <span style="color:red">*</span>
            Permission
          </label>
          <select id="accessPermissionSelect" class="form-control">
            <option value="">-- Select Permission --</option>
            <option value="CRUD">EDITABLE</option>
            <option value="VIEW">VIEW</option>
            <option value="NOT_ACCESSIBLE">Not Accessible</option>
          </select>
        </div>
      </div>

      <hr style="border: 1px solid #ccc; margin: 15px 0;">

      <!-- Submit -->
      <div class="row" style="margin-bottom:2%;">
        <div class="col-md-12">
          <button type="button" id="assignAccessRoleBtn" class="btn btn-primary"
                  onclick="submitAccessRole();">
            Assign Access
          </button>
        </div>
      </div>

      <!-- hidden field to store selected field objCd -->
      <input type="hidden" id="accessRoleFieldObjCdHidden" value=""/>

    </div>
  </div>
</div>






<!-- ===================== PAGE SCRIPTS ===================== -->
<script type="text/javascript">

$(document).ready(function() {debugger;
	console.log("xyz");
});

    <%-- function saveTalentProfileDetails() {
        // Spinner helper (assumed defined globally)
        if (typeof showOPMcommonPageSpinner === 'function') {
            showOPMcommonPageSpinner();
        }

        var section = $('#sectionTalentProfile').val();
        var name = $('#nameTalentProfile').val();
        var objId = $('#ObjIdTalentProfile').val();
        var dataType = $('#dataTypeTalentProfile').val();
        var mandatory = $('#mandatoryTalentProfile').val();
        var editType = $('#editTypeTalentProfile').val();
        var objectCd = $('#objectCdTalentProfile').val();
        //var objectId = $('#objectIdTalentProfile').val();
        var description = $('#descriptionTalentProfile').val();
        var dataColumn = $('#dataColumnTalentProfile').val();
        //var massUploadAccess = $('#massUploadAccessTalentProfile').val();
        var validationMandatory = $('#validationMandatoryTalentProfile').val();

        $.ajax({
            url: getContextPathValue() + "/pages/saveTalentProfileDetails",
            type: "POST",
            data: {
                section: section,
                name: name,
                objId: objId,
                dataType: dataType,
                mandatory: mandatory,
                editType: editType,
                objectCd: objectCd,
                //objectId: objectId,
                description: description,
                dataColumn: dataColumn,
                massUploadAccess: "YES",
                validationMandatory: validationMandatory
            },
            success: function (response) {
                if (typeof hideOPMcommonPageSpinner === 'function') {
                    hideOPMcommonPageSpinner();
                }
                alert("Data saved successfully!");
                console.log("Response:", response);
            },
            error: function (jqxhr) {
                if (typeof hideOPMcommonPageSpinner === 'function') {
                    hideOPMcommonPageSpinner();
                }
                if (jqxhr.status == 401) {
                    window.location.href = "<%=request.getContextPath()%>/invalidatedSession";
                } else {
                    alert("Error saving data.");
                    console.error("Save error:", jqxhr);
                }
            }
        });
    }

    function getContextPathValue() {
        return "<%=request.getContextPath()%>";
    }

    // Optional: basic reset handler used by your button
    function getAllUploadedHRpolicies() {
        // If this is intended to reset the form, you can clear values here.
        // Otherwise, keep it as-is to call your policy loader.
        $('#sectionTalentProfile').val('Personal_Details');
        $('#nameTalentProfile').val('');
        //$('#ObjIdTalentProfile').val('');
        $('#descriptionTalentProfile').val('');
        $('#dataTypeTalentProfile').val('Select');
        $('#massUploadAccessTalentProfile').val('Select');
        $('#mandatoryTalentProfile').val('N');
        $('#editTypeTalentProfile').val('Select');
        $('#validationMandatoryTalentProfile').val('N');

        // Hidden fields reset
        $('#objectCdTalentProfile').val('');
        $('#objectIdTalentProfile').val('');
        $('#dataColumnTalentProfile').val('');
    } --%>
    
    /* ----------------------
    Dropdown selection logic
    ---------------------- */

 $(function(){
   // When dataType changes, if DROPDOWN selected => open modal
   $('#dataTypeTalentProfile').on('change', function(){
     var dtype = $(this).val();
     if (dtype === 'DROPDOWN') {
       // open modal and load existing sets
       openDropdownChoiceModal();
     } else {
       // clear any previous dropdown selection if user chooses another type
       $('#selectedDropdownAction').val('');
       $('#selectedDropdownValue').val('');
     }
   });

   // modal radio toggle
   $(document).on('change', 'input[name="dropdownChoice"]', function(){
     var v = $(this).val();
     if (v === 'EXISTING') {
       $('#existingDropdownDiv').show();
       $('#createDropdownDiv').hide();
     } else {
       $('#existingDropdownDiv').hide();
       $('#createDropdownDiv').show();
     }
   });

   // Confirm button
   $('#confirmDropdownChoiceBtn').on('click', function(){
     var choice = $('input[name="dropdownChoice"]:checked').val();
     if (choice === 'EXISTING') {
       var selectedId = $('#existingDropdownsSelect').val();
       if (!selectedId) {
         alert('Please select an existing dropdown set.');
         return;
       }
       $('#selectedDropdownAction').val('EXISTING');
       $('#selectedDropdownValue').val(selectedId);
     } else { // CREATE
       var newName = $('#newDropdownNameInput').val().trim();
       if (!newName) {
         alert('Please enter a name for the new dropdown set.');
         $('#newDropdownNameInput').focus();
         return;
       }
       $('#selectedDropdownAction').val('CREATE');
       $('#selectedDropdownValue').val(newName);
     }

     // close modal
     $('#dropdownChoiceModal').modal('hide');
   });

 }); // end ready

//Open modal: clears previous values, loads existing sets, shows modal
 function openDropdownChoiceModal() {
   // clear previous selections
   $('#selectedDropdownAction').val('');
   $('#selectedDropdownValue').val('');
   $('#newDropdownNameInput')?.val?.(''); // safe if element exists elsewhere

   var $sel = $('#existingDropdownsSelect');
   if ($sel.length) {
     $sel.empty().append('<option value="">-- Loading... --</option>');
     $sel.prop('disabled', true);
   }

   // show modal (static backdrop so user picks)
   $('#dropdownChoiceModal').modal({backdrop:'static', keyboard:false});

   // call your existing loader if present, otherwise fallback to the default one
   if (typeof loadExistingDropdownSets === 'function') {
     loadExistingDropdownSets();
   } else {
     // fallback simple ajax (adjust URL if needed)
     $.ajax({
       url: getContextPathValue() + '/pages/getDropdownSets',
       type: 'GET',
       dataType: 'json',
       cache: false,
       success: function(resp) {
         console.log('getDropdownSets response (fallback):', resp);
         var list = [];
         if (Array.isArray(resp)) list = resp;
         else if (resp && Array.isArray(resp.data)) list = resp.data;
         var $s = $('#existingDropdownsSelect');
         $s.empty().append('<option value="">-- Select --</option>');
         list.forEach(function(it){
           var id = it.objCd || it.lkup_type || it.id || it.SET_ID || it.setId || it.name || it;
           var name = it.name || it.lkup_type || it.SET_NAME || it.setName || it;
           $s.append($('<option>',{ value: id, text: name }));
         });
         $s.prop('disabled', false);
       },
       error: function() {
         var $s = $('#existingDropdownsSelect');
         $s.empty().append('<option value="">-- Failed to load --</option>').prop('disabled', true);
       }
     });
   }
 }

 // Cancel modal: clear hidden fields and keep dropdownAction empty
 function cancelDropdownChoice() {
   $('#selectedDropdownAction').val('');
   $('#selectedDropdownValue').val('');
   $('#dropdownChoiceModal').modal('hide');
 }

 // Confirm button: ensure a selection, set hidden fields, close modal
 $(function(){
   $('#confirmDropdownChoiceBtn').off('click').on('click', function(){
     var selectedId = $('#existingDropdownsSelect').val();
     if (!selectedId) {
       alert('Please select an existing dropdown set.');
       return;
     }

     $('#selectedDropdownAction').val('EXISTING');
     $('#selectedDropdownValue').val(selectedId);

     $('#dropdownChoiceModal').modal('hide');
   });
 });

 /* Fetch existing dropdown sets from server
    NOTE: endpoint assumed as /pages/getDropdownSets  if your endpoint differs, replace URL only.
    Accepts response as array or { data: [...] } and uses properties objCd/name or id/name.
 */
 function loadExistingDropdownSets() {
	  if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

	  $.ajax({
	    url: getContextPathValue() + '/pages/getDropdownSets',
	    type: 'GET',
	    dataType: 'json',
	    cache: false,
	    success: function(resp) {
	      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

	      // DEBUG: always log the raw response so you can inspect structure
	      console.log('getDropdownSets response:', resp);

	      var list = [];

	      // 1) If server returned top-level array
	      if (Array.isArray(resp)) {
	        list = resp;
	      }
	      // 2) If server returned wrapper like { status: ..., data: [...] }
	      else if (resp && Array.isArray(resp.data)) {
	        list = resp.data;
	      }
	      // 3) other common wrappers
	      else if (resp && Array.isArray(resp.rows)) {
	        list = resp.rows;
	      }
	      else if (resp && Array.isArray(resp.sets)) {
	        list = resp.sets;
	      }
	      // 4) sometimes server returns { data: { list: [...] } } or nested
	      else if (resp && resp.data && Array.isArray(resp.data.data)) {
	        list = resp.data.data;
	      }
	      // 5) if response is an object whose values are the rows (rare)
	      else if (resp && typeof resp === 'object' && !Array.isArray(resp)) {
	        // try to pick some array value
	        for (var k in resp) {
	          if (Array.isArray(resp[k])) { list = resp[k]; break; }
	        }
	      }

	      var $sel = $('#existingDropdownsSelect');
	      if ($sel.length === 0) {
	        console.error('Selector #existingDropdownsSelect not found in DOM');
	        return;
	      }

	      $sel.empty();

	      // If list is array of plain strings (e.g. ["A","B"])
	      if (list.length > 0 && typeof list[0] === 'string') {
	        $sel.append('<option value="">-- Select --</option>');
	        list.forEach(function(s) {
	          $sel.append($('<option>', { value: s, text: s }));
	        });
	        $sel.prop('disabled', false);
	        return;
	      }

	      // If list is array of objects (maps)
	      if (Array.isArray(list) && list.length > 0) {
	        $sel.append('<option value="">-- Select --</option>');
	        list.forEach(function(item) {
	          // Normalize common key names
	          var id = item.objCd || item.SET_ID || item.setId || item.id || item.ID || item.LOOKUP_ID || item.lookup_id || item.lkup_type || item.LKUP_TYPE;
	          var name = item.name || item.SET_NAME || item.setName || item.NAME || item.lkup_type || item.LKUP_TYPE;

	          // If still empty, attempt to pick first string field
	          if ((!id || id === '') && typeof item === 'object') {
	            for (var p in item) {
	              if (!id && (typeof item[p] === 'string' || typeof item[p] === 'number')) {
	                id = item[p];
	                break;
	              }
	            }
	          }
	          if ((!name || name === '') && typeof item === 'object') {
	            for (var q in item) {
	              if (!name && (typeof item[q] === 'string' || typeof item[q] === 'number')) {
	                name = item[q];
	                break;
	              }
	            }
	          }

	          if (id == null) id = ''; // fallback
	          if (name == null) name = id;

	          // append only if id is present; otherwise allow using name as id/text
	          $sel.append($('<option>', { value: id, text: name }));
	        });

	        $sel.prop('disabled', false);
	        return;
	      }

	      // If we reach here, nothing useful found
	      $sel.append('<option value="">-- No dropdown sets available --</option>');
	      $sel.prop('disabled', true);
	      console.warn('loadExistingDropdownSets: no dropdown sets found in response');
	    },
	    error: function(jqxhr) {
	      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();
	      if (jqxhr.status == 401) {
	        window.location.href = getContextPathValue() + '/invalidatedSession';
	      } else {
	        console.error('Error loading dropdown sets', jqxhr);
	        var $sel = $('#existingDropdownsSelect');
	        if ($sel.length) {
	          $sel.empty().append('<option value="">-- Failed to load --</option>').prop('disabled', true);
	        }
	      }
	    }
	  });
	}

 /* -------------------------
    Modified saveTalentProfileDetails (only small additions)
    -------------------------
    This keeps all existing params intact but appends:
      dropdownAction => '' | 'EXISTING' | 'CREATE'
      dropdownValue  => existingId or newName
 */
 function saveTalentProfileDetails() {
     if (typeof showOPMcommonPageSpinner === 'function') {
         showOPMcommonPageSpinner();
     }

     var section = $('#sectionTalentProfile').val();
     var name = $('#nameTalentProfile').val();
     var objId = $('#ObjIdTalentProfile').length ? $('#ObjIdTalentProfile').val() : '';
     var dataType = $('#dataTypeTalentProfile').val();
     var mandatory = $('#mandatoryTalentProfile').val();
     //var editType = $('#editTypeTalentProfile').val();
     var objectCd = $('#objectCdTalentProfile').val();
     var description = $('#descriptionTalentProfile').val();
     var dataColumn = $('#dataColumnTalentProfile').val();
     //var validationMandatory = $('#validationMandatoryTalentProfile').val();

     // If DROPDOWN selected ensure user already selected/created from modal
     if (dataType === 'DROPDOWN') {
       var dropdownAction = $('#selectedDropdownAction').val();
       var dropdownValue = $('#selectedDropdownValue').val();
       if (!dropdownAction) {
         // force modal to open
         alert('Please choose Existing or Create new dropdown for DataType DROPDOWN.');
         // open modal for user action
         openDropdownChoiceModal();
         if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();
         return;
       }
     } else {
       var dropdownAction = '';
       var dropdownValue = '';
     }

     $.ajax({
         url: getContextPathValue() + "/pages/saveTalentProfileDetails",
         type: "POST",
         data: {
             section: section,
             name: name,
             objId: objId,
             dataType: dataType,
             mandatory: mandatory,
             //editType: editType,
             objectCd: objectCd,
             description: description,
             dataColumn: dataColumn,
             massUploadAccess: "YES",
             //validationMandatory: validationMandatory,
             // new/optional parameters (backend may ignore if not supported)
             dropdownAction: dropdownAction,
             dropdownValue: dropdownValue
         },
         success: function (response) {
             if (typeof hideOPMcommonPageSpinner === 'function') {
                 hideOPMcommonPageSpinner();
             }
             alert("Data saved successfully!");
             console.log("Response:", response);
             // keep rest of behavior unchanged
         },
         error: function (jqxhr) {
             if (typeof hideOPMcommonPageSpinner === 'function') {
                 hideOPMcommonPageSpinner();
             }
             if (jqxhr.status == 401) {
                 window.location.href = "<%=request.getContextPath()%>/invalidatedSession";
             } else {
                 alert("Error saving data.");
                 console.error("Save error:", jqxhr);
             }
         }
     });
 }

 /* End of additions */
    

    function saveTalentProfileSection() {
        // Optional spinner (if defined globally)
        if (typeof showOPMcommonPageSpinner === 'function') {
            showOPMcommonPageSpinner();
        }

        // Collect values (trim for safety)
        var layout = ($('#layoutTalentProfile').val() || '').trim();
        var approvalType = ($('#approvalTypeTalentProfile').val() || '').trim();
        var name = ($('#nameTalentProfileSection').val() || '').trim();
        //var objId = ($('#ObjIdTalentProfileSection').val()|| '').trim();
        var multiData = ($('#multidataTalentProfile').val() || '').trim();

        // Basic validation (matches 'required' on inputs)
        var errors = [];
        if (!layout) errors.push("Layout is required.");
        if (!approvalType) errors.push("Approval Type is required.");
        if (!name) errors.push("Name is required.");
        //if (!objId) errors.push("ObjId is required.");

        if (errors.length) {
            if (typeof hideOPMcommonPageSpinner === 'function') {
                hideOPMcommonPageSpinner();
            }
            alert(errors.join("\n"));
            return;
        }

        // Prevent double submits
        var $btn = $('#saveTalentProfileSectionBtn');
        $btn.prop('disabled', true);

        $.ajax({
            url: getContextPathValue() + "/pages/saveTalentProfileSectionDetails",
            type: "POST",
            // Note: jQuery will send application/x-www-form-urlencoded by default.
            // We do NOT set any charset header here; no ISO-8859-1 present.
            data: {
                layout: layout,
                approvalType: approvalType,
                name: name,
                //objId: objId,
                multiData: multiData
            },
            success: function (response) {
                if (typeof hideOPMcommonPageSpinner === 'function') {
                    hideOPMcommonPageSpinner();
                }
                alert("Section saved successfully!");
                console.log("Response:", response);
                if(typeof loadAllDropdowns === "function"){
                	loadAllDropdowns();
                }
            },
            error: function (jqxhr) {
                if (typeof hideOPMcommonPageSpinner === 'function') {
                    hideOPMcommonPageSpinner();
                }
                if (jqxhr.status == 401) {
                    window.location.href = "<%=request.getContextPath()%>/invalidatedSession";
                } else {
                    alert("Error saving section.");
                    console.error("Save Section error:", jqxhr);
                }
            },
            complete: function () {
                $btn.prop('disabled', false);
            }
        });
    }
      
    // Bind change handler once DOM is ready
       $(function () {
           $('#selectFieldNameTalentProfile').on('change', function () {debugger;
               const parentObjCd = $(this).val(); // value holds parent objCd

               resetFieldDropdown();

               if (parentObjCd) {
                   fetchFieldNamesByObjCd(parentObjCd);
               }
           });
       });

       // Reset Field dropdown to default disabled state
       function resetFieldDropdown() {
           const $fieldSelect = $('#selectFieldObjCdTalentProfile');
           $fieldSelect.prop('disabled', true);
           $fieldSelect.empty().append('<option value="">-- Select Field --</option>');
       }

       // Fetch fields { name, objCd } for selected name
       function fetchFieldNamesByObjCd(parentObjCd) { debugger;

           if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

           $.ajax({
               url: getContextPathValue() + "/pages/getFieldNamesByObjCd",
               type: "GET",
               data: { objCd: parentObjCd },
               dataType: "json",
               cache: false,
               success: function (response) {

                   if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

                   let list;

                   // Handle both possible response structures
                   if (Array.isArray(response)) {
                       list = response;
                   } else if (response && Array.isArray(response.data)) {
                       list = response.data;
                   } else {
                       console.warn("Unexpected response format", response);
                       list = [];
                   }

                   console.log("Fields list received:", list);

                   populateFieldDropdown(list);
               },
               error: function (jqxhr) {
                   if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

                   if (jqxhr.status == 401) {
                       window.location.href = "<%=request.getContextPath()%>/invalidatedSession";
                   } else {
                       alert("Error loading fields for the selected name.");
                       console.error("Load fields error:", jqxhr);
                   }
               }
           });
       }

       // Populate Field dropdown with { name, objCd }
       function populateFieldDropdown(fieldList) {
    const $fieldSelect = $('#selectFieldObjCdTalentProfile');

    resetFieldDropdown();

    if (!Array.isArray(fieldList) || fieldList.length === 0) {
        return;
    }

    fieldList.forEach(function (item, idx) {

        const name =
            item.name ||
            item.fieldName ||
            item.FIELD_NAME ||
            item.field_name;

        const objCd =
            item.objCd ||
            item.fieldObjCd ||
            item.FIELD_OBJ_CD ||
            item.obj_cd ||
            item.objcd;

        if (name && objCd) {
            $fieldSelect.append(
                $('<option>', { value: objCd, text: name })
            );
        } else {
            console.warn("Skipping row missing keys at index", idx, item);
        }
    });

    $fieldSelect.prop('disabled', false);
}


       <%-- // Context path helper
       function getContextPathValue() {
           return "<%=request.getContextPath()%>";
       }

      //this is for updating the field name
 
'use strict';

/* UTF-8 defaults to avoid ISO-8859-1 warnings globally */
$.ajaxSetup({
  contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
  headers: { 'Accept': 'application/json; charset=UTF-8' },
  cache: false,
  beforeSend: function (xhr) {
    if (xhr && xhr.overrideMimeType) xhr.overrideMimeType('application/json; charset=UTF-8');
  }
});

/* RAW JSP context path helper (must render as <%=request.getContextPath()%>) */
function getContextPathValue() {
  return "<%=request.getContextPath()%>";
} --%>

/**
 * OPEN MODAL:
 * - Reads the currently selected Field from #selectFieldObjCdTalentProfile
 * - Pre-fills old name + objCd
 * - Shows the modal
 */
function updateTalentProfileFieldName() {
  const $fieldSelect = $('#selectFieldObjCdTalentProfile');

  // Guard: ensure a field is selected
  const selectedObjCd = $fieldSelect.val();
  const selectedName  = $fieldSelect.find(':selected').text();

  if (!selectedObjCd) {
    alert('Please select a Field first.');
    return;
  }

  // Pre-fill modal
  $('#oldFieldNameDisplay').val(selectedName);
  $('#newFieldNameInput').val(''); // reset
  $('#selectedFieldObjCdHidden').val(selectedObjCd);
  $('#oldFieldNameHidden').val(selectedName);

  // Show modal
  $('#updateFieldNameModal').modal('show');
}

/**
 * SUBMIT UPDATED NAME:
 * - Reads newName, oldName, objCd
 * - Validates input
 * - POSTs to controller using your URL convention
 * - On success: closes modal, updates the dropdown text, notifies user
 */
/* function submitUpdatedFieldName() {
  const newName = ($('#newFieldNameInput').val() || '').trim();
  const oldName = $('#oldFieldNameHidden').val();
  const objCd   = $('#selectedFieldObjCdHidden').val();
  const mendatory = $('#updateMandatoryTalentProfile').val();

  // Client-side validation
  if (!newName) {
    alert('Please enter the new field name.');
    $('#newFieldNameInput').focus();
    return;
  }
  if (newName === oldName) {
    alert('New field name cannot be the same as the old field name.');
    $('#newFieldNameInput').focus();
    return;
  }
  if (newName.length > 200) {
    alert('New field name is too long (max 200 characters).');
    $('#newFieldNameInput').focus();
    return;
  }

  // Spinner
  //if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

  $.ajax({
    url: getContextPathValue() + "/pages/updateTalentProfileFieldName", // <-- controller endpoint
    type: "POST",
    dataType: "json",
    contentType: "application/x-www-form-urlencoded; charset=UTF-8",
    data: {
      objCd: objCd,
      oldFieldName: oldName,
      newFieldName: newName,
      mendatory: mendatory
    },
    success: function (resp) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      // Handle both bare JSON or wrapped metadata
      const ok = (Array.isArray(resp) ? true : (resp && resp.status === 'success'));
      if (!ok) {
        alert((resp && resp.message) ? resp.message : 'Update failed.');
        return;
      }

      // Close modal
      $('#updateFieldNameModal').modal('hide');

      // Update the selected option text in the Field dropdown
      const $fieldSelect = $('#selectFieldObjCdTalentProfile');
      $fieldSelect.find(':selected').text(newName);

      alert('Field name updated successfully!');
      console.log('Update response:', resp);
    },
    error: function (jqxhr) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      if (jqxhr.status === 401) {
        window.location.href = getContextPathValue() + "/invalidatedSession";
      } else {
        alert('Error updating field name.');
        console.error('Update error:', jqxhr);
      }
    }
  });
} */

/* Bind the modal submit button */
$(function () {
  $('#confirmUpdateFieldNameBtn').on('click', function (e) {
    e.preventDefault();
    //submitUpdatedFieldName();
  });
});


// here starting the pop up screen code
/* $(function () {

	  // Reset modal every time
	  $('#updateFieldNameModal').on('show.bs.modal', function () {
	    $('input[name="updateChoice"]').prop('checked', false);
	    $('#changeNameSection').hide();
	    $('#changeMandatorySection').hide();
	    $('#submitNameBtn').hide();
	    $('#submitMandatoryBtn').hide();
	    $('#newFieldNameInput').val('');
	  });

	  // Handle user choice
	  $('input[name="updateChoice"]').on('change', function () {
	    var choice = $(this).val();

	    if (choice === 'NAME') {
	      $('#changeNameSection').show();
	      $('#changeMandatorySection').hide();
	      $('#submitNameBtn').show();
	      $('#submitMandatoryBtn').hide();
	    }

	    if (choice === 'MANDATORY') {
	      $('#changeMandatorySection').show();
	      $('#changeNameSection').hide();
	      $('#submitMandatoryBtn').show();
	      $('#submitNameBtn').hide();
	    }
	  });

	}); */

	$('#confirmUpdateFieldNameBtn').on('click', function () {

	    var nameObjCd   = $('#selectFieldNameTalentProfile').val();
	    var fieldObjCd  = $('#selectFieldObjCdTalentProfile').val();

	    var newFieldName = $('#selectFieldNameTalentProfile').val().trim();
	    var mandatoryVal = $('#updateMandatoryTalentProfile').val();

	    if (!nameObjCd || !fieldObjCd) {
	        alert('Please select Name and Field');
	        return;
	    }

	    // At least one change must be provided
	    if (!newFieldName && !mandatoryVal) {
	        alert('Please change Field Name or Mandatory');
	        return;
	    }

	    $.ajax({
	        url: getContextPathValue() + "/pages/updateTalentProfileField",
	        type: "POST",
	        data: {
	            nameObjCd: $('#selectFieldNameTalentProfile').val(),
	            fieldObjCd: $('#selectFieldObjCdTalentProfile').val(),
	            newFieldName: $('#selectFieldNameTalentProfile').val().trim(),   // optional
	            mandatory: $('#updateMandatoryTalentProfile').val()  // optional
	        },
	        dataType: "json",
	        cache: false,
	        success: function (response) {

	            if (typeof hideOPMcommonPageSpinner === 'function') {
	                hideOPMcommonPageSpinner();
	            }

	            console.log("Update field response:", response);

	            if (response && response.status === "SUCCESS") {
	                alert("Field updated successfully");
	                $('#updateFieldNameModal').modal('hide');
	            } else {
	                alert(response.message || "Unable to update field");
	            }
	        },
	        error: function (jqxhr) {

	            if (typeof hideOPMcommonPageSpinner === 'function') {
	                hideOPMcommonPageSpinner();
	            }

	            if (jqxhr.status == 401) {
	                window.location.href = "<%=request.getContextPath()%>/invalidatedSession";
	            } else {
	                alert("Error while updating field");
	                console.error("Update field error:", jqxhr);
	            }
	        }
	    });

	});
	
	
	/* ================= DELETE OPTION CHANGE ================= */
	/* $('#deleteOptionTalentProfile').on('change', function () {
	    var option = $(this).val();

	    $('#deleteSectionObjCdTalentProfile').val('');
	    $('#deleteFieldObjCdTalentProfile').empty()
	        .append('<option value="">-- Select Field --</option>')
	        .prop('disabled', true);

	    if (option === 'SECTION') {
	        $('#deleteSectionRow').show();
	        $('#deleteFieldRow').hide();
	    } else if (option === 'FIELD') {
	        $('#deleteSectionRow').show();
	        $('#deleteFieldRow').show();
	    } else {
	        $('#deleteSectionRow').hide();
	        $('#deleteFieldRow').hide();
	    }
	}); */

	/* ================= LOAD FIELDS ON SECTION CHANGE ================= */
	/* $('#deleteSectionObjCdTalentProfile').on('change', function () {

	    var sectionObjCd = $(this).val();
	    var deleteOption = $('#deleteOptionTalentProfile').val();

	    if (deleteOption !== 'FIELD' || !sectionObjCd) {
	        return;
	    }

	    $('#deleteFieldObjCdTalentProfile').prop('disabled', true)
	        .empty().append('<option value="">Loading...</option>');

	    $.ajax({
	        url: '<c:url value="/pages/getFieldNamesByObjCd"/>',
	        type: 'GET',
	        data: { objCd: sectionObjCd },
	        success: function (res) {
	            $('#deleteFieldObjCdTalentProfile').empty()
	                .append('<option value="">-- Select Field --</option>');

	            if (res && res.status === 'success' && res.data) {
	                $.each(res.data, function (i, obj) {
	                    $('#deleteFieldObjCdTalentProfile').append(
	                        '<option value="' + obj.objCd + '">' + obj.name + '</option>'
	                    );
	                });
	                $('#deleteFieldObjCdTalentProfile').prop('disabled', false);
	            }
	        },
	        error: function () {
	            alert('Failed to load fields');
	        }
	    });
	}); */

	/* ================= DELETE ACTION ================= */
	/* function deleteTalentProfileData() {

	    var deleteOption = $('#deleteOptionTalentProfile').val();
	    var sectionObjCd = $('#deleteSectionObjCdTalentProfile').val();
	    var fieldObjCd = $('#deleteFieldObjCdTalentProfile').val();

	    if (!deleteOption) {
	        alert('Please select delete option');
	        return;
	    }

	    if (!sectionObjCd) {
	        alert('Please select section');
	        return;
	    }

	    if (deleteOption === 'FIELD' && !fieldObjCd) {
	        alert('Please select field');
	        return;
	    }

	    if (!confirm('Are you sure you want to delete?')) {
	        return;
	    }

	    $.ajax({
	        url: '<c:url value="/pages/deleteTalentProfileData"/>',
	        type: 'POST',
	        data: {
	            deleteType: deleteOption,
	            sectionObjCd: sectionObjCd,
	            fieldObjCd: fieldObjCd
	        },
	        success: function (res) {
	            alert('Delete request submitted successfully');
	        },
	        error: function () {
	            alert('Error while deleting');
	        }
	    });
	} */
	
	/* =========================
	   DELETE OPTION CHANGE
	========================= */
	/* ====== Helpers (reuse your existing getContextPathValue if present) ====== */
	function tp_getContextPath() {
	  // Use your JSP helper or fallback to request-rendered context path
	  if (typeof getContextPathValue === 'function') return getContextPathValue();
	  return "<%=request.getContextPath()%>";
	}

	/* ====== Reset field dropdown (like update's resetFieldDropdown) ====== */
	function tp_resetDeleteFieldDropdown() {
	  const $fieldSelect = $('#deleteFieldObjCdDropdown');
	  $fieldSelect.prop('disabled', true);
	  $fieldSelect.empty().append('<option value="">-- Select Field --</option>');
	  $('#deleteFieldObjCdHidden').val('');
	}

	/* ====== Populate field dropdown (same pattern as update) ====== */
	function tp_populateDeleteFieldDropdown(fieldList) {
	  const $fieldSelect = $('#deleteFieldObjCdDropdown');

	  tp_resetDeleteFieldDropdown();

	  if (!Array.isArray(fieldList) || fieldList.length === 0) {
	    return;
	  }

	  fieldList.forEach(function (item, idx) {

	    // Prefer the camelCase objCd/name that your working update code expects,
	    // but fallback to other common column names if needed.
	    const objCd =
	      item.objCd ||
	      item.fieldObjCd ||
	      item.FIELD_OBJ_CD ||
	      item.obj_cd ||
	      item.objcd ||
	      item.OBJ_CD ||
	      '';

	    const name =
	      item.name ||
	      item.fieldName ||
	      item.FIELD_NAME ||
	      item.field_name ||
	      item.NAME ||
	      '';

	    if (!objCd) {
	      console.warn("Skipping row missing objCd at index", idx, item);
	      return;
	    }

	    $fieldSelect.append(
	      $('<option>', { value: objCd, text: name || objCd })
	    );
	  });

	  $fieldSelect.prop('disabled', false);
	}

	/* ====== Load fields from server (supports both response formats) ====== */
	function tp_loadDeleteFieldsBySection(parentObjCd) {

	  // spinner (if used globally)
	  if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

	  $.ajax({
	    url: tp_getContextPath() + "/pages/getFieldNamesByObjCd",
	    type: "GET",
	    data: { objCd: parentObjCd },
	    dataType: "json",
	    cache: false,
	    success: function (response) {

	      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

	      let list = [];

	      // handle both kinds of responses: array or { data: [...] }
	      if (Array.isArray(response)) {
	        list = response;
	      } else if (response && Array.isArray(response.data)) {
	        list = response.data;
	      } else {
	        console.warn("Unexpected response format for getFieldNamesByObjCd:", response);
	      }

	      console.log("tp_loadDeleteFieldsBySection -> parsed list:", list);

	      tp_populateDeleteFieldDropdown(list);
	    },
	    error: function (jqxhr) {

	      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

	      if (jqxhr.status == 401) {
	        window.location.href = tp_getContextPath() + "/invalidatedSession";
	      } else {
	        alert("Error loading fields for the selected section.");
	        console.error("Load fields error:", jqxhr);
	      }
	    }
	  });
	}

	/* ====== Bind handlers (DOM ready) ====== */
	$(function () {

	  // When delete option changes (SECTION vs FIELD)
	  $('#deleteOptionTalentProfile').on('change', function () {
	    var opt = $(this).val();

	    // Reset UI
	    tp_resetDeleteFieldDropdown();
	    $('#deleteFieldObjCdHidden').val('');

	    if (opt === 'FIELD') {
	      // show field select area (assume your markup uses #deleteFieldDiv)
	      $('#deleteFieldDiv').show();
	    } else {
	      // hide field area
	      $('#deleteFieldDiv').hide();
	    }
	  });

	  // When section changes: if user selected FIELD deletion, load fields
	  $('#deleteSectionObjCd').on('change', function () {
	    var sectionObjCd = $(this).val();
	    var deleteOption = $('#deleteOptionTalentProfile').val();

	    if (deleteOption === 'FIELD' && sectionObjCd) {
	      tp_loadDeleteFieldsBySection(sectionObjCd);
	    } else {
	      // ensure dropdown reset
	      tp_resetDeleteFieldDropdown();
	    }
	  });

	  // Capture field selection and store in hidden input (so AJAX will have it)
	  $('#deleteFieldObjCdDropdown').on('change', function () {
	    var fieldObjCd = $(this).val();
	    $('#deleteFieldObjCdHidden').val(fieldObjCd);
	    console.log("tp: delete fieldObjCd selected ->", fieldObjCd);
	  });

	});

	/* ====== DELETE AJAX (single controller, same pattern) ====== */
	function deleteTalentProfileData() {

	  var deleteType = $('#deleteOptionTalentProfile').val();
	  var sectionObjCd = $('#deleteSectionObjCd').val();
	  var fieldObjCd = $('#deleteFieldObjCdHidden').val(); // stored on select change

	  if (!deleteType) {
	    alert("Please choose Delete Option (SECTION / FIELD).");
	    return;
	  }

	  if (!sectionObjCd) {
	    alert("Please select Section.");
	    return;
	  }

	  if (deleteType === 'FIELD' && !fieldObjCd) {
	    alert("Please select Field to delete.");
	    return;
	  }

	  if (!confirm("Are you sure you want to delete?")) return;

	  if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

	  $.ajax({
	    url: tp_getContextPath() + "/pages/deleteTalentProfileData",
	    type: "POST",
	    dataType: "json",
	    cache: false,
	    data: {
	      deleteType: deleteType,
	      sectionObjCd: sectionObjCd,
	      fieldObjCd: fieldObjCd
	    },
	    success: function (response) {

	      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

	      console.log("deleteTalentProfileData -> response:", response);

	      if (response && (response.status === 'success' || response.status === 'SUCCESS')) {
	        alert(response.message || "Delete operation succeeded.");
	        // optional: refresh UI, reset selects
	        $('#deleteOptionTalentProfile').val('');
	        $('#deleteSectionObjCd').val('');
	        tp_resetDeleteFieldDropdown();
	        $('#deleteFieldDiv').hide();
	      } else {
	        alert(response.message || "Delete operation failed.");
	      }
	    },
	    error: function (jqxhr) {

	      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

	      if (jqxhr.status == 401) {
	        window.location.href = tp_getContextPath() + "/invalidatedSession";
	      } else {
	        alert("Error while deleting. Check console for details.");
	        console.error("Delete error:", jqxhr);
	      }
	    }
	  });

	}
	
	/* function toggleTalentProfileSection() {
        var body = document.getElementById("talentProfileSectionBody");
        var icon = document.getElementById("tpSectionToggleIcon");

        if (body.style.display === "none") {
            body.style.display = "block";
            icon.innerHTML = "";
        } else {
            body.style.display = "none";
            icon.innerHTML = "";
        }
    } */
    function toggleTalentProfileSection() {

        var $body = $('#talentProfileSectionBody');
        var $icon = $('#tpSectionToggleIcon');

        if ($body.is(':visible')) {

            $body.slideUp(200);

            $icon.removeClass('icon-double-angle-up')
                 .addClass('icon-double-angle-down');

        } else {

            $body.slideDown(200);

            $icon.removeClass('icon-double-angle-down')
                 .addClass('icon-double-angle-up');
        }
    }
    
    function toggleInsertFieldSection() {

        var $body = $('#insertFieldSectionBody');
        var $icon = $('#insertFieldToggleIcon');

        if ($body.is(':visible')) {
            $body.slideUp(200);
            $icon.removeClass('icon-double-angle-up')
                 .addClass('icon-double-angle-down');
        } else {
            $body.slideDown(200);
            $icon.removeClass('icon-double-angle-down')
                 .addClass('icon-double-angle-up');
        }
    }
    
    function toggleUpdateFieldSection() {

        var $body = $('#updateFieldSectionBody');
        var $icon = $('#updateFieldToggleIcon');

        if ($body.is(':visible')) {
            $body.slideUp(200);
            $icon.removeClass('icon-double-angle-up')
                 .addClass('icon-double-angle-down');
        } else {
            $body.slideDown(200);
            $icon.removeClass('icon-double-angle-down')
                 .addClass('icon-double-angle-up');
        }
    }

    function toggleDeleteFieldSection() {

        var $body = $('#deleteFieldSectionBody');
        var $icon = $('#deleteFieldToggleIcon');

        if ($body.is(':visible')) {
            $body.slideUp(200);
            $icon.removeClass('icon-double-angle-up')
                 .addClass('icon-double-angle-down');
        } else {
            $body.slideDown(200);
            $icon.removeClass('icon-double-angle-down')
                 .addClass('icon-double-angle-up');
        }
    }
    
    // this part is for Access Role part
    /* ================= Helper: context path (uses existing function if present) ================= */
function ar_getContextPath() {
  if (typeof getContextPathValue === 'function') return getContextPathValue();
  return "<%=request.getContextPath()%>";
}

/* ================= Toggle collapse ================= */
function toggleAccessRoleSection() {
  var $body = $('#accessRoleSectionBody');
  var $icon = $('#accessRoleToggleIcon');

  if ($body.is(':visible')) {
    $body.slideUp(200);
    $icon.removeClass('icon-double-angle-up').addClass('icon-double-angle-down');
  } else {
    $body.slideDown(200);
    $icon.removeClass('icon-double-angle-down').addClass('icon-double-angle-up');
  }
}

/* ================= Reset & populate helpers (reuse style from update/delete) ================= */
function ar_resetFieldDropdown() {
  var $fld = $('#accessRoleFieldSelect');
  $fld.prop('disabled', true).empty().append('<option value="">-- Select Field --</option>');
  $('#accessRoleFieldObjCdHidden').val('');
}

function ar_populateFieldDropdown(list) {
  var $fld = $('#accessRoleFieldSelect');
  ar_resetFieldDropdown();

  if (!Array.isArray(list) || list.length === 0) {
    return;
  }

  list.forEach(function(item) {
    // prefer camelCase but fallback
    var objCd = item.objCd || item.fieldObjCd || item.OBJ_CD || item.obj_cd || item.objcd || '';
    var name  = item.name  || item.fieldName || item.FIELD_NAME || item.NAME || item.field_name || objCd;
    if (!objCd) return;
    $fld.append($('<option>', { value: objCd, text: name }));
  });

  $fld.prop('disabled', false);
}

/* ================= Load fields (supports array or {data:[]}) ================= */
function ar_loadFieldsForSection(parentObjCd) {
  if (!parentObjCd) return;
  if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

  $.ajax({
    url: ar_getContextPath() + '/pages/getFieldNamesByObjCd',
    type: 'GET',
    data: { objCd: parentObjCd },
    dataType: 'json',
    cache: false,
    success: function(response) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      var list = [];
      if (Array.isArray(response)) {
        list = response;
      } else if (response && Array.isArray(response.data)) {
        list = response.data;
      } else {
        console.warn('Unexpected response for getFieldNamesByObjCd', response);
      }

      ar_populateFieldDropdown(list);
    },
    error: function(jqxhr) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();
      if (jqxhr.status == 401) {
        window.location.href = ar_getContextPath() + '/invalidatedSession';
      } else {
        alert('Error loading fields for the selected section.');
        console.error('Field load error:', jqxhr);
      }
    }
  });
}

/* ================= Bind handlers on ready ================= */
$(function() {

  // Scope change: show/hide field dropdown
  $('#accessRoleOption').on('change', function() {
    var v = $(this).val();
    ar_resetFieldDropdown();
    $('#accessRoleSectionSelect').val(''); // optional: keep, or remove if undesired

    if (v === 'FIELD') {
      $('#accessRoleFieldDiv').show();
    } else {
      $('#accessRoleFieldDiv').hide();
    }
  });

  // Section change: if FIELD mode loaded then fetch fields
  $('#accessRoleSectionSelect').on('change', function() {
    var sectionObjCd = $(this).val();
    var opt = $('#accessRoleOption').val();
    if (opt === 'FIELD' && sectionObjCd) {
      ar_loadFieldsForSection(sectionObjCd);
    } else {
      ar_resetFieldDropdown();
    }
  });

  // Field change: save value to hidden
  $('#accessRoleFieldSelect').on('change', function() {
    var val = $(this).val();
    $('#accessRoleFieldObjCdHidden').val(val);
    console.log('accessRole: selected fieldObjCd ->', val);
  });

});

/* ================= Submit Access Role ================= */
function submitAccessRole() {

  var scope = $('#accessRoleOption').val(); // SECTION / FIELD
  var sectionObjCd = $('#accessRoleSectionSelect').val();
  var fieldObjCd = $('#accessRoleFieldObjCdHidden').val();
  var roleCode = $('#accessRoleSelect').val();
  var permission = $('#accessPermissionSelect').val();

  // Basic validation
  if (!scope) { alert('Please select scope (Whole Section / Particular Field).'); return; }
  if (!sectionObjCd) { alert('Please select section.'); return; }
  if (scope === 'FIELD' && !fieldObjCd) { alert('Please select field.'); return; }
  if (!roleCode) { alert('Please select role.'); return; }
  if (!permission) { alert('Please select permission.'); return; }

  if (!confirm('Are you sure you want to assign this permission?')) return;

  if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

  $.ajax({
    url: ar_getContextPath() + '/pages/assignAccessRole', // controller you will implement
    type: 'POST',
    dataType: 'json',
    cache: false,
    data: {
      scope: scope,                       // SECTION | FIELD
      sectionObjCd: sectionObjCd,
      fieldObjCd: (scope === 'FIELD' ? fieldObjCd : ''),
      roleCode: roleCode,
      permission: permission
    },
    success: function(response) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      console.log('assignAccessRole -> response:', response);

      if (response && (response.status === 'success' || response.status === 'SUCCESS')) {
        alert(response.message || 'Access assigned successfully.');
        // reset UI optionally
        $('#accessRoleOption').val('');
        $('#accessRoleSectionSelect').val('');
        ar_resetFieldDropdown();
        $('#accessRoleFieldDiv').hide();
        $('#accessRoleSelect').val('');
        $('#accessPermissionSelect').val('');
      } else {
        alert(response.message || 'Failed to assign access role.');
      }
    },
    error: function(jqxhr) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      if (jqxhr.status == 401) {
        window.location.href = ar_getContextPath() + '/invalidatedSession';
      } else {
        alert('Error while assigning access role.');
        console.error('assignAccessRole error:', jqxhr);
      }
    }
  });
}

// here this part of code is for Role Access section 
function submitAccessRole() {
  // collect values
  var scope = $('#accessRoleOption').val(); // SECTION | FIELD
  var sectionObjCd = $('#accessRoleSectionSelect').val();
  var fieldObjCd = $('#accessRoleFieldObjCdHidden').val() || ''; // may be empty for SECTION
  var roleCode = $('#accessRoleSelect').val();
  var permission = $('#accessPermissionSelect').val();

  // basic client validation (same as before)
  if (!scope) { alert('Please select scope (Whole Section / Particular Field).'); return; }
  if (!sectionObjCd) { alert('Please select section.'); return; }
  if (scope === 'FIELD' && !fieldObjCd) { alert('Please select field.'); return; }
  if (!roleCode) { alert('Please select role.'); return; }
  if (!permission) { alert('Please select permission.'); return; }

  if (!confirm('Are you sure you want to assign this permission?')) return;

  // spinner (if available)
  if (typeof showOPMcommonPageSpinner === 'function') showOPMcommonPageSpinner();

  $.ajax({
    url: getContextPathValue() + "/pages/assignAccessRoleTalentProfile",   // controller endpoint
    type: "POST",
    dataType: "json",
    cache: false,
    data: {
      scope: scope,                       // SECTION | FIELD
      sectionObjCd: sectionObjCd,
      fieldObjCd: (scope === 'FIELD' ? fieldObjCd : ''),
      roleCode: roleCode,
      permission: permission
    },
    success: function (resp) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      // Accept either {status:'success'...} or {status:'SUCCESS'...}
      var ok = resp && (resp.status === 'success' || resp.status === 'SUCCESS');
      if (ok) {
        alert(resp.message || 'Access assigned successfully.');
        // optional: reset UI
        $('#accessRoleOption').val('');
        $('#accessRoleSectionSelect').val('');
        ar_resetFieldDropdown(); // your helper
        $('#accessRoleFieldDiv').hide();
        $('#accessRoleSelect').val('');
        $('#accessPermissionSelect').val('');
      } else {
        alert((resp && resp.message) ? resp.message : 'Failed to assign access role.');
        console.log('assignAccessRole returned:', resp);
      }
    },
    error: function (jqxhr) {
      if (typeof hideOPMcommonPageSpinner === 'function') hideOPMcommonPageSpinner();

      if (jqxhr.status == 401) {
        window.location.href = getContextPathValue() + "/invalidatedSession";
      } else {
        alert("Error assigning access role. See console for details.");
        console.error("assignAccessRole error:", jqxhr);
      }
    }
  });
}





//////////////////////////////////////////////////////////////////////////
$(document).ready(function () {

    var allSections = [];

    /* ================= LOAD FROM CONTROLLER ================= */
    function loadSections() {
        $.ajax({
            url: "<%=request.getContextPath()%>/pages/getComponentsByTenant",
            type: "GET",
            dataType: "json",
            success: function (resp) {

                if (resp && resp.data) {
                    allSections = resp.data;
                } else if (Array.isArray(resp)) {
                    allSections = resp;
                }

                renderList(allSections);
            }
        });
    }

    /* ================= RENDER LIST ================= */
    function renderList(list) {

        var box = $("#sectionDropdownList");
        box.empty();

        if (!list.length) {
            box.append('<div class="dropdown-item">No data</div>');
            return;
        }

        list.forEach(function (item) {
            var id = item.objCd;
            var name = item.name;

            box.append(
                '<div class="dropdown-item" data-id="' + id + '">' + name + '</div>'
            );
        });
    }

    /* ================= SHOW DROPDOWN ================= */
    $("#sectionTalentProfileSearch").on("focus click", function () {
        $("#sectionDropdownList").show();
    });

    /* ================= FILTER WHILE TYPING ================= */
    $("#sectionTalentProfileSearch").on("keyup", function () {

        var val = $(this).val().toLowerCase();

        var filtered = allSections.filter(function (item) {
            return item.name.toLowerCase().includes(val);
        });

        renderList(filtered);
        $("#sectionDropdownList").show();
    });

    /* ================= SELECT VALUE ================= */
    $(document).on("click", ".dropdown-item", function () {

        var id = $(this).data("id");
        var text = $(this).text();

        $("#sectionTalentProfile").val(id);            // hidden value
        $("#sectionTalentProfileSearch").val(text);    // visible text
        $("#sectionDropdownList").hide();
    });

    /* ================= CLOSE WHEN CLICK OUTSIDE ================= */
    $(document).click(function (e) {
        if (!$(e.target).closest("#sectionDropdownWrapper").length) {
            $("#sectionDropdownList").hide();
        }
    });

    /* ================= RELOAD AFTER SAVE ================= */
    $(document).on("click", "#saveTalentProfileDetails", function () {
        setTimeout(loadSections, 1500);
    });

    /* ================= INITIAL LOAD ================= */
    loadSections();

});

function loadAllDropdowns(){
    fetchDropdownData(function(data){

        createDropdown("sectionDropdown", "sectionTalentProfile", data, "name", "objCd");
        createDropdown("nameDropdown", "selectFieldNameTalentProfile", data, "name", "objCd");

    });
}


/////////////role/////////////////////////

function initRoleSearchDropdown() {

    var wrapper = $("#roleDropdown");
    var display = wrapper.find(".role-dropdown-display");
    var list = wrapper.find(".role-dropdown-list");
    var search = wrapper.find(".role-dropdown-search");
    var optionsDiv = wrapper.find(".role-dropdown-options");
    var select = $("#accessRoleSelect");

    function renderOptions(filter = "") {

        optionsDiv.empty();

        select.find("option").each(function () {

            var value = $(this).val();
            var text = $(this).text();

            if (!value) return;

            if (text.toLowerCase().includes(filter.toLowerCase())) {

                var opt = $("<div>").text(text).attr("data-value", value);

                opt.on("click", function () {
                    display.text(text);
                    select.val(value);
                    list.hide();
                });

                optionsDiv.append(opt);
            }
        });
    }

    renderOptions();

    display.on("click", function () {
        $(".role-dropdown-list").hide();
        list.toggle();
        search.val("").focus();
        renderOptions();
    });

    search.on("keyup", function () {
        renderOptions($(this).val());
    });

    $(document).on("click", function (e) {
        if (!wrapper.is(e.target) && wrapper.has(e.target).length === 0) {
            list.hide();
        }
    });
}

$(document).ready(function () {
    initRoleSearchDropdown();
});
</script>
