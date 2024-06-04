From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zig-0.12.0
Date: Tue, 04 Jun 2024 01:51:16 +0000
Message-ID: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build zig-0.12.0

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/3ilc0q7g7253778mhyg3gcvb8i4f7mh2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'lib/std/zig/system.zig')
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rlfnj131b950dnssjrmy481nkl01rz9h-zig-0.12.0-doc/share/doc/zig -DCMAKE_INSTALL_INFODIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/c1ib07kj7baid3s3wf5m98hcpbvgs8mk-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/c1ib07kj7baid3s3wf5m98hcpbvgs8mk-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/c1ib07kj7baid3s3wf5m98hcpbvgs8mk-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/j1m288ws3vzqvkv67ylnpq5vggsb63kj-zig-0.12.0 -DCMAKE_SKIP_BUILD_RPATH:BOOL=TRUE -DZIG_TARGET_MCPU:STRING=baseline -DZIG_STATIC_LLVM:BOOL=TRUE 
-- The C compiler identification is Clang 17.0.6
-- The CXX compiler identification is Clang 17.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/jjik6a6s9xlyrnb8icjy4z3pfl5fswmb-clang-17.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/jjik6a6s9xlyrnb8icjy4z3pfl5fswmb-clang-17.0.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring zig version 0.12.0
-- Found llvm: /nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWindowsManifest.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMXRay.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLibDriver.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDlltoolDriver.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMCoverage.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLineEditor.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMXCoreDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMXCoreCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMXCoreDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMXCoreInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMX86TargetMCA.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMX86Disassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMX86AsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMX86CodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMX86Desc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMX86Info.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWebAssemblyDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWebAssemblyAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWebAssemblyCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWebAssemblyUtils.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWebAssemblyDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWebAssemblyInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMVEDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMVEAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMVECodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMVEDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMVEInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSystemZDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSystemZAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSystemZCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSystemZDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSystemZInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSparcDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSparcAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSparcCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSparcDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSparcInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRISCVTargetMCA.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRISCVDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRISCVAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRISCVCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRISCVDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRISCVInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMPowerPCDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMPowerPCAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMPowerPCCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMPowerPCDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMPowerPCInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMNVPTXCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMNVPTXDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMNVPTXInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMSP430Disassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMSP430AsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMSP430CodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMSP430Desc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMSP430Info.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMipsDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMipsAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMipsCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMipsDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMipsInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLoongArchDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLoongArchAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLoongArchCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLoongArchDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLoongArchInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLanaiDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLanaiCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLanaiAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLanaiDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLanaiInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMHexagonDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMHexagonCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMHexagonAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMHexagonDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMHexagonInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBPFDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBPFAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBPFCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBPFDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBPFInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAVRDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAVRAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAVRCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAVRDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAVRInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMARMDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMARMAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMARMCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMARMDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMARMUtils.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMARMInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUTargetMCA.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUDesc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUUtils.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAMDGPUInfo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAArch64Disassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAArch64AsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAArch64CodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAArch64Desc.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAArch64Utils.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAArch64Info.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMOrcJIT.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMWindowsDriver.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMCJIT.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMJITLink.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMInterpreter.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMExecutionEngine.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRuntimeDyld.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMOrcTargetProcess.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMOrcShared.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDWP.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoLogicalView.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoGSYM.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMOption.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMObjectYAML.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMObjCopy.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMCA.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMCDisassembler.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLTO.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMCFGuard.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMFrontendOpenACC.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMFrontendHLSL.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMExtensions.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libPolly.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libPollyISL.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMPasses.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMCoroutines.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMipo.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMInstrumentation.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMVectorize.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMLinker.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMFrontendOpenMP.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDWARFLinkerParallel.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDWARFLinker.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMGlobalISel.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMIRParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAsmPrinter.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSelectionDAG.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMCodeGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMTarget.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMObjCARCOpts.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMCodeGenTypes.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMIRPrinter.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMInterfaceStub.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMFileCheck.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMFuzzMutate.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMScalarOpts.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMInstCombine.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAggressiveInstCombine.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMTransformUtils.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBitWriter.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAnalysis.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMProfileData.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSymbolize.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoBTF.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoPDB.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoMSF.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoDWARF.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMObject.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMTextAPI.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMCParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMIRReader.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMAsmParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMMC.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDebugInfoCodeView.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBitReader.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMFuzzerCLI.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMCore.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMRemarks.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBitstreamReader.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMBinaryFormat.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMTargetParser.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMTableGen.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMSupport.a;/nix/store/dli2is6w8xq5j04ip3mlz0q7x35cyvdb-llvm-17.0.6-lib/lib/libLLVMDemangle.a;-lm;-lz;-ltinfo;-lxml2 (Required is at least version "17")
-- Found clang: /nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangFrontendTool.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangCodeGen.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangFrontend.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangDriver.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangSerialization.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangSema.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangStaticAnalyzerFrontend.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangStaticAnalyzerCheckers.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangStaticAnalyzerCore.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangAnalysis.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangASTMatchers.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangAST.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangParse.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangSema.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangBasic.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangEdit.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangLex.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangARCMigrate.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangRewriteFrontend.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangRewrite.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangCrossTU.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangIndex.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangToolingCore.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangExtractAPI.a;/nix/store/cszg7af9jqbjhs9ndadz0hs48nssk4hs-clang-17.0.6-lib/lib/libclangSupport.a (Required is at least version "17")
-- Found lld: /nix/store/68nwvy24dbvvp6inp19plb1jlwvx7ch0-lld-17.0.6-lib/lib/liblldMinGW.a;/nix/store/68nwvy24dbvvp6inp19plb1jlwvx7ch0-lld-17.0.6-lib/lib/liblldELF.a;/nix/store/68nwvy24dbvvp6inp19plb1jlwvx7ch0-lld-17.0.6-lib/lib/liblldCOFF.a;/nix/store/68nwvy24dbvvp6inp19plb1jlwvx7ch0-lld-17.0.6-lib/lib/liblldWasm.a;/nix/store/68nwvy24dbvvp6inp19plb1jlwvx7ch0-lld-17.0.6-lib/lib/liblldMachO.a;/nix/store/68nwvy24dbvvp6inp19plb1jlwvx7ch0-lld-17.0.6-lib/lib/liblldCommon.a (Required is at least version "17")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Configuring done (2.1s)
-- Generating done (0.2s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /tmp/nix-build-zig-0.12.0.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j10 SHELL=/nix/store/60qp4q78hlg1fsvq4np6iv0gpqrl4v4p-bash-5.2p26/bin/bash
[ 36%] [32mBuilding C object CMakeFiles/zig-wasm2c.dir/stage1/wasm2c.c.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang_cc1as_main.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_llvm-ar.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o[0m
[ 36%] [32mBuilding CXX object CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o[0m
In file included from /tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_llvm.cpp:16:
[1m/tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_llvm.h:11:10: [0m[0;1;31mfatal error: [0m[1m'stdbool.h' file not found[0m
   11 | #include <sIn file included from t/tmp/nix-build-zig-0.12.0.drv-0/source/stage1/wasm2c.c:3:
In file included from /tmp/nix-build-zig-0.12.0.drv-0/source/stage1/FuncGen.h:d4b:
o[1mo/tmp/nix-build-zig-0.12.0.drv-0/source/stage1/panic.hl:.4h:>10[0m:
       [0m| [0;1;31m[0;1;32mfatal error:          ^~~~~~~~~~~[0m
[1m[0m'stdio.h' file not found[0m
    4 | #include <stdio.h>[0m
      | [0;1;32m         ^~~~~~~~~
[0mIn file included from /tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_clang_cc1_main.cppIn file included from :/tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_clang.cpp15::
15[1m:
/nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/Stack.h[1m:/tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_clang.h:11:10: [0m[0;1;31mfatal error: [0m[1m'inttypes.h' file not found[0m
17   :1110 | :# [0m[0;1;31mfatal error: [0m[1m'cstddef' file not found[0minclude <intty
   pes.h>[0m
      17| [0;1;32m |          ^~~~~~~~~~~~#inc
[0mlude <cstddef>[0m
      | [0;1;32m         ^~~~~~~~~
[0mIn file included from /tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_clang_cc1as_main.cpp:14:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/Diagnostic.h:17:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/DiagnosticIDs.h:17:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/LLVM.h:21:
In file included from /nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/Support/Casting.h:17:
[1m/nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/Support/Compiler.h:20:10: [0m[0;1;31mfatal error: [0m[1m'stddef.h' file not found[0m
   20 | #include <stddef.h>[0m
      | [0;1;32m         ^~~~~~~~~~
[0mIn file included from /tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_clang_driver.cpp:14:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Driver/Driver.h:12:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/Diagnostic.h:17:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/DiagnosticIDs.h:17:
In file included from /nix/store/mc7308qgpk8zh59k210icp6sy38wczgr-clang-17.0.6-dev/include/clang/Basic/LLVM.h:21:
In file included from /nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/Support/Casting.h:17:
[1m/nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/Support/Compiler.h:20:10: [0m[0;1;31mfatal error: [0m[1m'stddef.h' file not found[0m
   20 | #include <sIn file included from t/tmp/nix-build-zig-0.12.0.drv-0/source/src/zig_llvm-ar.cpp:14:
In file included from /nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/ADT/StringExtras.hd:d17e:
fIn file included from ./nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/ADT/APSInt.hh:>18[0m:

      | In file included from /nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/ADT/APInt.h[0;1;32m         ^~~~~~~~~~
:18:
[1m/nix/store/if3f5z5p2rd3nr3w4m79iccs0fc0hl6q-llvm-17.0.6-dev/include/llvm/Support/Compiler.h:20:[0m10: [0m[0;1;31mfatal error: [0m[1m'stddef.h' file not found[0m
   20 | #include <stddef.h>[0m
      | [0;1;32m         ^~~~~~~~~~
[0m1 error generated.
make[2]: *** [CMakeFiles/zig-wasm2c.dir/build.make:76: CMakeFiles/zig-wasm2c.dir/stage1/wasm2c.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:117: CMakeFiles/zig-wasm2c.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:90: CMakeFiles/zigcpp.dir/src/zig_llvm-ar.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:146: CMakeFiles/zigcpp.dir/src/zig_clang_cc1as_main.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:118: CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:76: CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:104: CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/zigcpp.dir/build.make:132: CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:91: CMakeFiles/zigcpp.dir/all] Error 2
make: *** [Makefile:136: all] Error 2

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata
@andrewrk @AndersonTorres @figsoda

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/qgbn0imyridkb9527v6gnv6z3jzzprb9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317055
