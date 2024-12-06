From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnucash on aarch64-darwin
Date: Fri, 06 Dec 2024 17:33:10 +0000
Message-ID: <362511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362511
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce
Through home manager
```
home.packages= lib.attrValues {
      inherit (pkgs)
        gnucash 
}

```
## Build log

Build Log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/7qnf1c8brvi7wyw4l85h2vhi3gmrlg37-gnucash-docs-5.9.drv^*'
got build log for '/nix/store/7qnf1c8brvi7wyw4l85h2vhi3gmrlg37-gnucash-docs-5.9.drv' from 'daemon'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2jz3fg2i7fxkdndzxy362zb2q7sliw3n-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/doc/gnucash-docs -DCMAKE_INSTALL_INFODIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/include -DCMAKE_INSTALL_SBINDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l8n4jk7l60yb7jag3i17bz57s7rvf0rd-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/l8n4jk7l60yb7jag3i17bz57s7rvf0rd-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/l8n4jk7l60yb7jag3i17bz57s7rvf0rd-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9
-- The C compiler identification is Clang 16.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/l8n4jk7l60yb7jag3i17bz57s7rvf0rd-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
[33mCMake Warning at CMakeLists.txt:109 (message):
  Can't find fop.  You will not be able to generate PDF files.

[0m
-- Mobi file format support is disabled.  Specify -DWITH_MOBI=ON if you want to enable it.
-- Configuring done (1.6s)
-- Generating done (0.6s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_INSTALL_NAME_DIR
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /tmp/nix-build-gnucash-docs-5.9.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin/bash
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: -j8 SHELL=/nix/store/7dkrmf9gqhwl6cz766s26j3k4a6z0n00-bash-5.2p37/bin/bash install
[36mInstall the project...[0m
-- Install configuration: "Release"
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/fdl-appendix.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/legal.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_oview.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_basics.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_accts.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_txns.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_importing.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_configuring.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_cbook.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_cc.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_expenses.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_loans.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_invest.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_reports.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_capgain.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_currency.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_dep.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_bus_features.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_budgets.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_oth_assets.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_python_bindings.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/ch_import_business_data.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/gnc-glossary.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/appendixa.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/appendixd.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/index.docbook
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/gnc-docbookx.dtd
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/gnc-gui-struct.dtd
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/gnc-gui-C.dtd
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/accts_CreateAssetsAccount.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/accts_DefaultExpenseAccounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/accts_DefaultIncomeAccounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/accts_toplevel.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/accts_tree.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_AccountRelationships.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_AccountRelationships.svg
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_Accounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_CheckAccount.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_EmptyAccounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_NewAccountHierarchySetup.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_NewAccountHierarchySetup_Accounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_NewAccountHierarchySetup_Finish.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_NewAccountHierarchySetup_Setup.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_NewAccountHierarchySetup_currency.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_NewBookOpts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_SaveSQL.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_SaveXML.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/basics_TipOfDay.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_billedit.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_billnew.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_billpost.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_jobnew.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_payment.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_vendorfind.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ap_vendornew.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_custfind.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_custnew.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoicechange1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoicechange2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoicechange3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoiceedit.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoicenew.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoicepost.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_invoiceprint.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_jobnew.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_ar_payment.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_co_reg.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_pay_ex1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_pay_ex2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_pay_ex3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_pay_ex4.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_tax_main.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_tax_new.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_terms_main.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/bus_terms_new.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/capgain_app2main.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/capgain_app3main.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/capgain_appmain.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_CashFlow.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_TransactionRptAssets.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_TransactionRptExpenses.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_atm.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_bankstmt.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_chartaccts5.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_checkexamp.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_gcashdata4.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_reconciledCheckAct.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_reconexamp.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_servch.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cbook_transferin.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_CashFlow.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_Reversing_Transaction_1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_Reversing_Transaction_2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_TransactionRptExpenses.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_TransactionRptVisa.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_accounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_final.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_interest.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_payment.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_purchases.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_reconcile.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_reconcile_init.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/cc_refund.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_AfterGetOnlineQuotes.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_BeforeGetOnlineQuotes.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_addcurr.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_main1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_main2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_main3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_peditor.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_AfterBoat.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_AfterStocks.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_BeforeBoat.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_BeforeStocks.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_Commodities.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_MoveMoney.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_SetExchangeRate.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_purchase_ToAmount.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_Price_Database_initial.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_acct_setup.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_acct_setup_2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_accts_after_tfr.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_accts_after_trf_back.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_balance_sheet.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_prices_after_trf_back.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_transfer_funds.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_transfer_trans1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_transfer_trans2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/currency_trading_trf_back.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/dep_assetmain.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/dep_assetreg.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/dep_example.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest2Lots0RegB4Scrub.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest2Lots1B4Scrub.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest2Lots2LotsAftScrubAcct.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest2Lots3RegAftScrubAcct.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLots2_BeforeScrub1Lot.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLots0_RegB4Scrub.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLots1_BeforeCreateLot.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLots2_RegAfterScrub1Lot.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLotsSplitLot0.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLotsSplitLot1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/investLotsSplitReg.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_AccountsPredef.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_SetupPortfolio2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_SetupPortfolio3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_dividendcash.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_dividendreinvest1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_int1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_int2-1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_int2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_int3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_merge2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_merge3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_newaccount.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_newsecurity.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_peditor.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_peditor2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_ret_of_cap.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_selectsecurity.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_sellstock.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_sellstock2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_sellstockManProfCombNet.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_sellstockManProfSep.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_sellstockManProfSepNet.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_setup_current.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_setup_portfolio1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_simplesplit1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_split1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_split2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_split3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_split4.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_stockmerge1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_stockvalue.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_stockvalue_report.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/invest_stockvalue_report_options.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_PrivateLoanCalculation.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_PrivateLoanFirstPayment.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_PrivateLoanInitial.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_PrivateLoanSecondPayment.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_PrivateLoanSecondPaymentAccounts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_fcalc.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_mortgage1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_mortgage2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/loans_mortgage3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/oview_intro.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/Report_Investment_Lots.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_CashFlow.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_TransactionRptChecking.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_TransactionRptExpenses.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_puttoget_Charts.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_puttoget_Charts1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_puttoget_Charts2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_reconcile_window1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_reconcile_window2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_reconcile_window3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_register_2account.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_register_2account2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_register_multiaccount.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_registersplit2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_registersplit3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_registersplit4.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_registersplit5.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_registersplit6.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_editor-2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_editor-3-frequency.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_editor-3-overview.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_editor-3-template.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_editor-4.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_editor_slr.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_ledger1.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_ledger2.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_ledger3.png
-- Installing: /nix/store/4rqhsk97wx5j26yiw5bvx858jw541vlj-gnucash-docs-5.9/share/help/C/gnucash-guide/figures/txns_sxn_ledger4.png
[31mCMake Error at C/guide/cmake_install.cmake:281 (file):
  file INSTALL cannot find
  "/tmp/nix-build-gnucash-docs-5.9.drv-0/source/build/share/doc//C/gnucash-guide":
  No such file or directory.
Call Stack (most recent call first):
  C/cmake_install.cmake:42 (include)
  cmake_install.cmake:42 (include)

[0m
make: *** [Makefile:100: install] Error 1

```
## Additional context

On aarch64-darwin

## Metadata

nix-shell -p nix-info --run "nix-info -m"                                                                                                                         …/nix on  lsp [$!] via ❄️  impure (mwb-snowfall-env) took 30s
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
 -
## Notify maintainers

@domenkozar @AndersonTorres @rski @nevivurn

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362511
