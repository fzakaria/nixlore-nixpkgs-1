From: "matt-phylum" <matt-phylum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghidra
Date: Fri, 03 Jan 2025 16:38:45 +0000
Message-ID: <370662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370662
X-GitHub-Login: matt-phylum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. On an aarch64 Mac with Rosetta installed, try to install the ghidra package.

## Build log

I had to remove some of the log because it is excessively large.

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bkfhqxy6ggxwqcz0z8qmwxh0g38r4442-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/hjr056xng9dxdm0q4scy3f2xrnvbivlq-0001-Use-protobuf-gradle-plugin.patch
patching file Ghidra/Debug/Debugger-gadp/build.gradle
patching file Ghidra/Debug/Debugger-isf/build.gradle
patching file Ghidra/Debug/Debugger-rmi-trace/build.gradle
Hunk #1 succeeded at 19 (offset 1 line).
Hunk #2 succeeded at 50 (offset 1 line).
patching file build.gradle
Hunk #1 succeeded at 82 (offset 8 lines).
patching file gradle/hasProtobuf.gradle
applying patch /nix/store/jp8r2lzf8wwmd8494jgmpg7f7jj6jyam-0002-Load-nix-extensions.patch
patching file Ghidra/Framework/Utility/src/main/java/utility/application/ApplicationUtilities.java
Hunk #1 succeeded at 52 (offset 16 lines).
applying patch /nix/store/987kyxlg2vssq5w7d0kw7hkkwrfaa7c3-0003-Remove-build-datestamp.patch
patching file Ghidra/RuntimeScripts/Common/support/buildExtension.gradle
Hunk #1 succeeded at 71 with fuzz 1 (offset -11 lines).
patching file gradle/root/distribution.gradle
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/private/tmp/nix-build-ghidra-11.2.1.drv-0/tmp.RJyl7S6GqG /private/tmp/nix-build-ghidra-11.2.1.drv-0/source
/private/tmp/nix-build-ghidra-11.2.1.drv-0/source
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 51182d0d765a1b2207948fe833bedaa02d01df72
Valid from: Thu Jan 02 15:55:08 UTC 2025 until: Fri Jan 03 15:55:08 UTC 2025
Certificate fingerprints:
	 SHA1: 64:0C:8B:BF:D6:0E:87:E3:7D:48:AC:FC:91:50:14:04:6E:39:BC:80
	 SHA256: B5:C2:C6:30:30:98:9D:3B:E9:D5:10:FB:EF:03:75:9D:81:3A:89:34:D9:98:7F:48:AF:30:AD:F9:B9:F8:3A:2E
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: D2 EA 79 DB D5 5E E2 8D   B7 3B 99 DC E5 F7 76 C0  ..y..^...;....v.
0010: F0 56 85 67                                        .V.g
]
]

#2: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#3: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: D2 EA 79 DB D5 5E E2 8D   B7 3B 99 DC E5 F7 76 C0  ..y..^...;....v.
0010: F0 56 85 67                                        .V.g
]
]

Trust this certificate? [no]:  Certificate was added to keystore
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

Welcome to Gradle 8.10.2!

Here are the highlights of this release:
 - Support for Java 23
 - Faster configuration cache
 - Better configuration cache reports

For more details see https://docs.gradle.org/8.10.2/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
URL: https://github.com/pxb1988/dex2jar/releases/download/v2.1/dex2jar-2.1.zip
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/lib/java-sarif-2.1-modified.jar
   Connecting...
URL: https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/android4me/AXMLPrinter2.jar
   Connecting...
URL: https://sourceforge.net/projects/yajsw/files/yajsw/yajsw-stable-13.12/yajsw-stable-13.12.zip
   Connecting...
URL: https://ftp.postgresql.org/pub/source/v15.3/postgresql-15.3.tar.gz
   Connecting...
URL: https://sourceforge.net/projects/pydev/files/pydev/PyDev%206.3.1/PyDev%206.3.1.zip
   Connecting...
URL: https://archive.eclipse.org/tools/cdt/releases/8.6/cdt-8.6.0.zip
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2012_x64.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2012_x86.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2015_x64.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2015_x86.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2017_x64.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2017_x86.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2019_x64.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vs2019_x86.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vsOlder_x64.fidb
   Connecting...
URL: https://github.com/NationalSecurityAgency/ghidra-data/raw/Ghidra_11.2.1/FunctionID/vsOlder_x86.fidb
   Connecting...
URL: https://files.pythonhosted.org/packages/8d/14/619e24a4c70df2901e1f4dbc50a6291eb63a759172558df326347dce1f0d/protobuf-3.20.3-py2.py3-none-any.whl
   Connecting...
URL: https://files.pythonhosted.org/packages/90/c7/6dc0a455d111f68ee43f27793971cf03fe29b6ef972042549db29eec39a2/psutil-5.9.8.tar.gz
   Connecting...
URL: https://files.pythonhosted.org/packages/c7/42/be1c7bbdd83e1bfb160c94b9cafd8e25efc7400346cf7ccdbdb452c467fa/setuptools-68.0.0-py3-none-any.whl
   Connecting...
URL: https://files.pythonhosted.org/packages/27/d6/003e593296a85fd6ed616ed962795b2f87709c3eee2bca4f6d0fe55c6d00/wheel-0.37.1-py2.py3-none-any.whl
   Connecting...
URL: https://files.pythonhosted.org/packages/ce/78/91db67e7fe1546dc8b02c38591b7732980373d2d252372f7358054031dd4/Pybag-2.2.12-py3-none-any.whl
   Connecting...
URL: https://files.pythonhosted.org/packages/d0/dd/b28df50316ca193dd1275a4c47115a720796d9e1501c1888c4bfa5dc2260/capstone-5.0.1-py3-none-win_amd64.whl
   Connecting...
URL: https://files.pythonhosted.org/packages/50/8f/518a37381e55a8857a638afa86143efa5508434613541402d20611a1b322/comtypes-1.4.1-py3-none-any.whl
   Connecting...
URL: https://files.pythonhosted.org/packages/83/1c/25b79fc3ec99b19b0a0730cc47356f7e2959863bf9f3cd314332bddb4f68/pywin32-306-cp312-cp312-win_amd64.whl
   Connecting...
Processing dex2jar-2.1.zip
Copying java-sarif-2.1-modified.jar to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/flatRepo
Copying AXMLPrinter2.jar to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/flatRepo
Copying yajsw-stable-13.12.zip to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/GhidraServer
Copying postgresql-15.3.tar.gz to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/BSim
Copying PyDev 6.3.1.zip to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/GhidraDev
Copying cdt-8.6.0.zip to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/GhidraDev
Copying vs2012_x64.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2012_x86.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2015_x64.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2015_x86.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2017_x64.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2017_x86.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2019_x64.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vs2019_x86.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vsOlder_x64.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying vsOlder_x86.fidb to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/fidb
Copying protobuf-3.20.3-py2.py3-none-any.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Copying psutil-5.9.8.tar.gz to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Copying setuptools-68.0.0-py3-none-any.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Copying wheel-0.37.1-py2.py3-none-any.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Copying Pybag-2.2.12-py3-none-any.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-agent-dbgeng
Copying capstone-5.0.1-py3-none-win_amd64.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-agent-dbgeng
Copying comtypes-1.4.1-py3-none-any.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-agent-dbgeng
Copying pywin32-306-cp312-cp312-win_amd64.whl to /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-agent-dbgeng

> Configure project :
Java: 21
Gradle: 8.10.2
Python3 command:  python3 (version 3.12)
Python3 pip version: 24.0
OS: Mac OS X
Arch: aarch64
Using platform: mac_arm_64

> Configure project :Debugger-agent-dbgeng
WARNING: dbgmodel.tlb omitted from ghidradbg python package

> Task :usage


*******************************************************************************************
			
GHIDRA GRADLE

    Note: Most tasks can can be used to affect all modules or can
          be run against a specific module. For example:

	from root project, "gradle buildHelp"  builds help for all modules.
	from root project, "gradle :Base:buildHelp" builds help for the "Base" module
	from the Base project dir, "gradle buildHelp" builds help for the "Base" module

Primary gradle tasks for Ghidra

    usage                           Displays this text                                      [root/usage.gradle]
    prepDev                         Prepares development environment                        [root/prepDev.gradle]
    eclipse                         Create eclipse projects                                 [root/eclipse.gradle]
    buildHelp                       Builds help                                             [root/buildHelp.gradle] 
    buildGhidra                     Builds Ghidra for the current platform                  [root/distribution.gradle]
    buildGhidra -PallPlatforms      Builds Ghidra for all platforms (assumes natives        [root/distribution.gradle]
                                      for other platforms are already built into
                                      appropriate os dirs)

Task rules:
    buildNatives[_platform]         Builds the native executables and libraries for the     [GPL/nativeBuildProperties.gradle]  
                                      current or specified platform (win_x86_64,
                                      linux_arm_64, mac_x86_64, etc.)



Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 29s
1 actionable task: 1 executed
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 

> Configure project :
Java: 21
Gradle: 8.10.2
Python3 command:  python3 (version 3.12)
Python3 pip version: 24.0
OS: Mac OS X
Arch: aarch64
Using platform: mac_arm_64

> Configure project :Debugger-agent-dbgeng
WARNING: dbgmodel.tlb omitted from ghidradbg python package

> Task :DB:processResources NO-SOURCE
> Task :Emulation:processResources NO-SOURCE
> Task :FileSystem:processResources NO-SOURCE
> Task :Generic:processResources
> Task :Help:processResources
> Task :AnnotationValidator:processResources
> Task :Graph:processResources
> Task :ProposedUtils:processResources NO-SOURCE
> Task :Framework-AsyncComm:processResources NO-SOURCE
> Task :Debugger-gadp:extractProto
> Task :Debugger-isf:extractProto
> Task :68000:processResources NO-SOURCE
> Task :Framework-Debugging:processResources
> Task :Project:processResources
> Task :8051:processResources NO-SOURCE
> Task :6502:ip
> Task :8048:ip
> Task :68000:ip
> Task :8051:ip
> Task :8048:saveSleighArgs
> Task :6502:saveSleighArgs
> Task :68000:saveSleighArgs
> Task :AARCH64:processResources NO-SOURCE
> Task :8085:ip
> Task :8051:saveSleighArgs
> Task :AnnotationValidator:ip
> Task :ARM:processResources NO-SOURCE
> Task :Atmel:processResources NO-SOURCE
> Task :AARCH64:ip
> Task :Gui:processResources
> Task :8085:saveSleighArgs
> Task :BSim:buildNatives UP-TO-DATE
> Task :BPF:ip
> Task :Atmel:ip
> Task :BPF:saveSleighArgs
> Task :ARM:ip
> Task :AARCH64:saveSleighArgs
> Task :BSimElasticPlugin:ip
> Task :ARM:saveSleighArgs
> Task :Atmel:saveSleighArgs

> Task :Docking:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :CodeCompare:processResources NO-SOURCE

> Task :BSimFeatureVisualizer:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :BSimFeatureVisualizer:ip
> Task :CodeCompare:ip
> Task :CP1600:ip
> Task :CR16:ip

> Task :BytePatterns:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :CP1600:saveSleighArgs
> Task :Dalvik:processResources NO-SOURCE
> Task :CR16:saveSleighArgs
> Task :DATA:processResources NO-SOURCE
> Task :DATA:ip
> Task :Dalvik:ip
> Task :DATA:saveSleighArgs
> Task :BytePatterns:ip
> Task :Dalvik:saveSleighArgs
> Task :DB:ip

> Task :ByteViewer:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :ByteViewer:ip
> Task :Debugger-agent-dbgeng:buildNatives UP-TO-DATE
> Task :Debugger-agent-dbgeng:processResources NO-SOURCE
> Task :Debugger-agent-dbgeng:assemblePyPackage

> Task :BSim:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Decompiler:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Debugger-agent-dbgmodel:buildNatives UP-TO-DATE
> Task :Debugger-agent-dbgmodel:processResources
> Task :BSim:ip
> Task :Debugger-agent-dbgmodel-traceloader:processResources NO-SOURCE

> Task :GraphServices:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Debugger-agent-frida:buildNatives UP-TO-DATE
> Task :Debugger-agent-frida:processResources NO-SOURCE
> Task :Debugger-agent-dbgmodel-traceloader:ip
> Task :Debugger-agent-gdb:buildNatives UP-TO-DATE

> Task :FunctionGraph:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Debugger-agent-lldb:buildNatives UP-TO-DATE
> Task :Debugger-agent-lldb:processResources NO-SOURCE
> Task :Debugger-agent-gdb:processResources
> Task :Debugger-agent-lldb:assemblePyPackage
> Task :Debugger-agent-gdb:assemblePyPackage

> Task :Debugger:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Debugger-agent-dbgmodel:ip
> Task :Debugger-agent-frida:ip
> Task :Debugger-api:processResources NO-SOURCE
> Task :Debugger-gadp:processResources
> Task :Debugger-gadp:ip
> Task :Debugger-api:ip
> Task :Debugger-jpda:processResources NO-SOURCE
> Task :Debugger-isf:processResources
> Task :Debugger-isf:ip
> Task :Debugger-jpda:ip
> Task :Framework-TraceModeling:processResources NO-SOURCE
> Task :Pty:processResources NO-SOURCE
> Task :DB:processTestResources NO-SOURCE
> Task :Generic:processTestResources
> Task :Docking:processTestResources NO-SOURCE
> Task :Project:processTestResources NO-SOURCE
> Task :Framework-AsyncComm:processTestResources NO-SOURCE
> Task :Framework-Debugging:processTestResources
> Task :Framework-TraceModeling:processTestResources NO-SOURCE
> Task :Debugger-swig-lldb:buildNatives UP-TO-DATE
> Task :Debugger-swig-lldb:processResources NO-SOURCE
> Task :Debugger-swig-lldb:ip
> Task :DebugUtils:processResources NO-SOURCE
> Task :DebugUtils:ip
> Task :Decompiler:CheckToolChain
> Task :Debugger:ip
> Task :Debugger:processTestResources NO-SOURCE
> Task :DecompilerDependent:processResources NO-SOURCE
> Task :DecompilerDependent:ip

> Task :Base:buildCPPParser
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home
Java Compiler Compiler Version 5.0 (Parser Generator)
(type "javacc" with no arguments for help)
Reading from file CPP.jj . . .
Note: UNICODE_INPUT option is specified. Please make sure you create the parser/lexer using a Reader with the correct character encoding.
Warning: Choice conflict in [...] construct at line 1878, column 8.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <QUOTED_TEXT>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 1924, column 5.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <QUOTED_TEXT>
         Consider using a lookahead of 2 or more for nested expansion.
File "TokenMgrError.java" does not exist.  Will create one.
File "ParseException.java" does not exist.  Will create one.
File "Token.java" does not exist.  Will create one.
File "SimpleCharStream.java" does not exist.  Will create one.
Parser generated with 0 errors and 2 warnings.

> Task :DemanglerGnu:ip
> Task :DMG:compileJava NO-SOURCE
> Task :DMG:processResources NO-SOURCE
> Task :DMG:classes UP-TO-DATE

> Task :Utility:compileJava
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Doclets:compileJava
> Task :Doclets:processResources NO-SOURCE
> Task :Doclets:classes

> Task :SoftwareModeling:generateGrammarSource
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home
warning(160): BaseLexer.g:5:2: tokenVocab option ignored in imported grammar BaseLexer
warning(160): BaseLexer.g:5:2: tokenVocab option ignored in imported grammar BaseLexer
warning(160): DisplayLexer.g:5:2: tokenVocab option ignored in imported grammar DisplayLexer
warning(160): BaseLexer.g:5:2: tokenVocab option ignored in imported grammar BaseLexer
warning(160): SemanticLexer.g:5:2: tokenVocab option ignored in imported grammar SemanticLexer

> Task :Doclets:jar

> Task :Debugger-rmi-trace:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Debugger-rmi-trace:extractProto
> Task :Debugger-rmi-trace:extractTestProto
> Task :Debugger-rmi-trace:processTestResources NO-SOURCE
> Task :Docking:ip
> Task :eBPF:processResources NO-SOURCE
> Task :Debugger-rmi-trace:extractIntegrationTestProto
> Task :Debugger-rmi-trace:extractPcodeTestProto
> Task :Debugger-rmi-trace:processIntegrationTestResources NO-SOURCE
> Task :eBPF:ip
> Task :Debugger-rmi-trace:extractScreenShotsProto
> Task :Debugger-rmi-trace:extractScriptsProto
> Task :eBPF:saveSleighArgs
> Task :Debugger-rmi-trace:ip
> Task :FileFormats:CheckToolChain
> Task :Emulation:ip

> Task :Base:buildCParser
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home
Java Compiler Compiler Version 5.0 (Parser Generator)
(type "javacc" with no arguments for help)
Reading from file C.jj . . .
Note: UNICODE_INPUT option is specified. Please make sure you create the parser/lexer using a Reader with the correct character encoding.
Warning: Choice conflict in [...] construct at line 1502, column 90.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <INTEGER_LITERAL>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 1502, column 92.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <INTEGER_LITERAL>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict involving two expansions at
         line 1569, column 9 and line 1592, column 9 respectively.
         A common prefix is: "static" "auto"
         Consider using a lookahead of 3 or more for earlier expansion.
Warning: Choice conflict in [...] construct at line 1570, column 9.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: "static"
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 1845, column 5.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <ATTRIBUTE>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 1855, column 20.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: ","
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 1858, column 18.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: ","
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict involving two expansions at
         line 1891, column 5 and line 1892, column 5 respectively.
         A common prefix is: <IDENTIFIER>
         Consider using a lookahead of 2 for earlier expansion.
Warning: Choice conflict in [...] construct at line 1891, column 18.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: ":"
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 1900, column 5.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <STRING_LITERAL>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)* construct at line 1929, column 24.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <PIDENTIFIER>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 1930, column 12.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: "("
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)* construct at line 1982, column 37.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <PINTEGER_LITERAL>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 1984, column 5.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: "("
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 1987, column 27.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <PSTRING_LITERAL>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 1987, column 59.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <PINTEGER_LITERAL>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)* construct at line 1991, column 29.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <PIDENTIFIER>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2035, column 49.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <ATTRIBUTE>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict involving two expansions at
         line 2126, column 5 and line 2129, column 5 respectively.
         A common prefix is: "#line" <LINENUMBER_LITERAL>
         Consider using a lookahead of 3 or more for earlier expansion.
Warning: Choice conflict involving two expansions at
         line 2127, column 5 and line 2129, column 5 respectively.
         A common prefix is: <STATICASSERT> "("
         Consider using a lookahead of 3 or more for earlier expansion.
Warning: Choice conflict involving two expansions at
         line 2128, column 5 and line 2129, column 5 respectively.
         A common prefix is: <PRAGMA> "("
         Consider using a lookahead of 3 or more for earlier expansion.
Warning: Choice conflict in [...] construct at line 2130, column 9.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <CONST>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2131, column 9.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <ATTRIBUTE>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2168, column 13.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <CONST>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2303, column 99.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <ATTRIBUTE>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)* construct at line 2331, column 13.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: "["
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2401, column 17.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: "["
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 2411, column 5.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <CONST>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2529, column 37.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: ","
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2708, column 11.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <ATTRIBUTE>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)+ construct at line 2720, column 3.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <IDENTIFIER>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in [...] construct at line 2772, column 7.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: <PRAGMA>
         Consider using a lookahead of 2 or more for nested expansion.
Warning: Choice conflict in (...)* construct at line 3006, column 5.
         Expansion nested within construct and expansion following construct
         have common prefixes, one of which is: "["
         Consider using a lookahead of 2 or more for nested expansion.
Warning:  "\"C\"" cannot be matched as a string literal token at line 1149, column 5. It will be matched as  <STRING_LITERAL>.
File "TokenMgrError.java" does not exist.  Will create one.
File "ParseException.java" does not exist.  Will create one.
File "Token.java" does not exist.  Will create one.
File "SimpleCharStream.java" does not exist.  Will create one.
Parser generated with 0 errors and 34 warnings.

> Task :Base:buildJavacc
> Task :Base:generateExtraHelpFiles

> Task :PDB:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :FileSystem:ip
> Task :Framework-AsyncComm:ip
> Task :Framework-Debugging:CheckToolChain

> Task :Debugger-agent-dbgeng:buildPyPackage
WARNING: The directory '/homeless-shelter/Library/Caches/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Looking in links: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Processing /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Debug/Debugger-agent-dbgeng/build/pypkg
  Installing build dependencies: started

> Task :DMG:compileDmgJava
/private/tmp/nix-build-ghidra-11.2.1.drv-0/source/GPL/DMG/src/dmg/java/mobiledevices/dmg/ghidra/GRandomAccessFile.java:84: warning: [removal] finalize() in Object has been deprecated and marked for removal
	protected void finalize() {
	               ^
1 warning

> Task :DMG:processDmgResources NO-SOURCE
> Task :DMG:dmgClasses

> Task :Debugger-agent-lldb:buildPyPackage
WARNING: The directory '/homeless-shelter/Library/Caches/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Looking in links: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Processing /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Debug/Debugger-agent-lldb/build/pypkg
  Installing build dependencies: started

> Task :DMG:jar
> Task :DMG:assemble
> Task :DMG:ip

> Task :Debugger-agent-gdb:buildPyPackage
WARNING: The directory '/homeless-shelter/Library/Caches/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Looking in links: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/dependencies/Debugger-rmi-trace
Processing /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Debug/Debugger-agent-gdb/build/pypkg
  Installing build dependencies: started

> Task :Framework-Debugging:compileExpCloneExitMac_arm_64ExecutableExpCloneExitC
> Task :Framework-Debugging:compileExpPrintMac_arm_64ExecutableExpPrintC

> Task :SoftwareModeling:generateGrammarSource
warning(162): ghidra/sleigh/grammar/SleighLexer.g:0:1: no lexer rules contributed to SleighLexer from imported grammar BaseLexer
warning(162): ghidra/sleigh/grammar/SleighLexer.g:0:1: no lexer rules contributed to SleighLexer from imported grammar BaseLexer
warning(160): BaseLexer.g:5:2: tokenVocab option ignored in imported grammar BaseLexer
warning(160): BaseLexer.g:5:2: tokenVocab option ignored in imported grammar BaseLexer

> Task :Framework-Debugging:linkExpPrintMac_arm_64Executable
> Task :SoftwareModeling:processResources
> Task :SoftwareModeling:generateTestGrammarSource NO-SOURCE
> Task :SoftwareModeling:processTestResources
> Task :Framework-Debugging:linkExpCloneExitMac_arm_64Executable
> Task :Framework-Debugging:expCloneExitMac_arm_64Executable
> Task :Framework-Debugging:expPrintMac_arm_64Executable

> Task :Base:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Utility:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.

> Task :FileFormats:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Utility:processResources NO-SOURCE
> Task :Utility:classes

> Task :Debugger-agent-dbgeng:buildPyPackage
  Installing build dependencies: finished with status 'done'
  Getting requirements to build wheel: started

> Task :Framework-Debugging:ip
> Task :Framework-Debugging:compileExpReadMac_arm_64ExecutableExpReadC

> Task :Debugger-agent-lldb:buildPyPackage
  Installing build dependencies: finished with status 'done'
  Getting requirements to build wheel: started
  Getting requirements to build wheel: finished with status 'done'
  Installing backend dependencies: started

> Task :Framework-Debugging:linkExpReadMac_arm_64Executable
> Task :Framework-Debugging:buildNatives
> Task :Framework-Debugging:expReadMac_arm_64Executable

> Task :Debugger-agent-gdb:buildPyPackage
  Installing build dependencies: finished with status 'done'
  Getting requirements to build wheel: started
  Getting requirements to build wheel: finished with status 'done'
  Installing backend dependencies: started
  Installing backend dependencies: finished with status 'done'
  Preparing metadata (pyproject.toml): started
  Preparing metadata (pyproject.toml): finished with status 'done'
Building wheels for collected packages: ghidragdb
  Building wheel for ghidragdb (pyproject.toml): started

> Task :Utility:jar
> Task :Framework-TraceModeling:ip
> Task :FunctionGraphDecompilerExtension:processResources
> Task :FunctionGraphDecompilerExtension:ip
> Task :FunctionGraph:ip
> Task :FileFormats:extractSevenZipNativeLibs
> Task :FileFormats:compileLzfseMac_arm_64ExecutableLzfseC
> Task :GhidraServer:processResources NO-SOURCE
> Task :GhidraServer:generateGhidraServerClasspath
> Task :FileFormats:linkLzfseMac_arm_64Executable
> Task :FileFormats:buildNatives
> Task :FileFormats:lzfseMac_arm_64Executable

> Task :Debugger-agent-gdb:buildPyPackage
  Building wheel for ghidragdb (pyproject.toml): finished with status 'done'
  Created wheel for ghidragdb: filename=ghidragdb-11.2-py3-none-any.whl size=34367 sha256=a13d27dae03a26132aacafb40e6ed0fc75011f8cd0bb7de9457374025b38f655
  Stored in directory: /private/tmp/nix-build-ghidra-11.2.1.drv-0/pip-ephem-wheel-cache-exc5723d/wheels/64/27/08/e1863d265248eb3e9b0ba525e7d48190db431dffb3a78fc0e5
Successfully built ghidragdb

> Task :Debugger-agent-lldb:buildPyPackage
  Installing backend dependencies: finished with status 'done'
  Preparing metadata (pyproject.toml): started
  Preparing metadata (pyproject.toml): finished with status 'done'
Building wheels for collected packages: ghidralldb
  Building wheel for ghidralldb (pyproject.toml): started
  Building wheel for ghidralldb (pyproject.toml): finished with status 'done'
  Created wheel for ghidralldb: filename=ghidralldb-11.2-py3-none-any.whl size=32316 sha256=ce0daab4caaabc2ec4a5d6e1ff3b89318fe93c735ddefc119ac5092fdb7efd5c
  Stored in directory: /private/tmp/nix-build-ghidra-11.2.1.drv-0/pip-ephem-wheel-cache-m5mmutee/wheels/6e/e9/c7/d2c56f0aadc548c8a3a95e7599cefc5b8a8840278ce6f58194
Successfully built ghidralldb

> Task :Debugger-agent-dbgeng:buildPyPackage
  Getting requirements to build wheel: finished with status 'done'
  Installing backend dependencies: started
  Installing backend dependencies: finished with status 'done'
  Preparing metadata (pyproject.toml): started
  Preparing metadata (pyproject.toml): finished with status 'done'
Building wheels for collected packages: ghidradbg
  Building wheel for ghidradbg (pyproject.toml): started
  Building wheel for ghidradbg (pyproject.toml): finished with status 'done'
  Created wheel for ghidradbg: filename=ghidradbg-11.2-py3-none-any.whl size=78800 sha256=a7bd35492874d1ae8b5e89ea989a8a90d16410080197491985f3d50be385bfff
  Stored in directory: /private/tmp/nix-build-ghidra-11.2.1.drv-0/pip-ephem-wheel-cache-5i5v5rlm/wheels/a2/c8/ee/c64f14873fef36059804a6e5979427013482f4f3331fedb985
Successfully built ghidradbg

> Task :GhidraGo:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :GhidraGo:ip

> Task :FunctionID:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :GhidraServer:ip
> Task :GnuDemangler:processResources NO-SOURCE
> Task :GnuDemangler:ip
> Task :FunctionID:ip
> Task :GnuDisassembler:ip
> Task :Debugger-agent-gdb:ip

> Task :GraphFunctionCalls:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Debugger-agent-lldb:ip
> Task :GraphFunctionCalls:ip
> Task :GraphServices:ip
> Task :Graph:ip
> Task :Debugger-agent-dbgeng:ip
> Task :HCS08:ip
> Task :Gui:ip
> Task :HCS12:processResources NO-SOURCE
> Task :HCS12:ip
> Task :HCS08:saveSleighArgs
> Task :HCS12:saveSleighArgs
> Task :JVM:processResources NO-SOURCE
> Task :FileFormats:ip
> Task :Help:ip
> Task :JVM:ip
> Task :JVM:saveSleighArgs

> Task :Jython:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Jython:jythonSrcCopy

> Task :LaunchSupport:compileJava
warning: [options] source value 8 is obsolete and will be removed in a future release
warning: [options] target value 8 is obsolete and will be removed in a future release
warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
3 warnings

> Task :Decompiler:compileSleighMac_arm_64ExecutableSleighC
> Task :Base:ip
> Task :Base:processTestResources
> Task :Decompiler:ip
> Task :LaunchSupport:processResources NO-SOURCE
> Task :LaunchSupport:classes
> Task :LaunchSupport:jar
> Task :Loongarch:processResources NO-SOURCE
> Task :Loongarch:ip
> Task :Loongarch:saveSleighArgs
> Task :M16C:ip
> Task :M16C:saveSleighArgs
> Task :M8C:ip
> Task :M8C:saveSleighArgs
> Task :MachineLearning:ip
> Task :MC6800:ip
> Task :MC6800:saveSleighArgs
> Task :MCS96:ip
> Task :MCS96:saveSleighArgs
> Task :MicrosoftCodeAnalyzer:processResources NO-SOURCE
> Task :Decompiler:compileSleighMac_x86_64ExecutableSleighC
> Task :MicrosoftDemangler:processResources NO-SOURCE
> Task :MicrosoftDemangler:ip
> Task :MicrosoftDmang:processResources NO-SOURCE
> Task :MicrosoftCodeAnalyzer:ip
> Task :MIPS:processResources NO-SOURCE
> Task :FunctionID:unpackFidDatabases
> Task :PA-RISC:ip
> Task :MIPS:ip
> Task :PA-RISC:saveSleighArgs
> Task :PDB:buildNatives UP-TO-DATE
> Task :MicrosoftDmang:ip
> Task :PIC:processResources NO-SOURCE
> Task :MIPS:saveSleighArgs
> Task :PowerPC:processResources NO-SOURCE
> Task :PIC:ip
> Task :PowerPC:ip
> Task :PIC:saveSleighArgs
> Task :PowerPC:saveSleighArgs
> Task :PDB:ip
> Task :Project:ip
> Task :ProposedUtils:ip
> Task :Pty:ip
> Task :Public_Release:compileJava NO-SOURCE
> Task :Public_Release:processResources
> Task :Public_Release:classes
> Task :Public_Release:jar
> Task :Public_Release:assemble
> Task :Public_Release:ip
> Task :Recognizers:processResources NO-SOURCE
> Task :Recognizers:ip
> Task :RISCV:processResources NO-SOURCE
> Task :RISCV:ip

> Task :ProgramGraph:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :ProgramGraph:ip
> Task :sample:ip
> Task :SampleTablePlugin:ip
> Task :RISCV:saveSleighArgs
> Task :SleighDevTools:ip

> Task :ProgramDiff:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :ProgramDiff:ip

> Task :Sarif:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :SourceCodeLookup:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :SourceCodeLookup:ip
> Task :Sparc:processResources NO-SOURCE
> Task :Sparc:ip
> Task :Sparc:saveSleighArgs
> Task :Sarif:ip
> Task :SuperH:ip
> Task :SuperH4:processResources NO-SOURCE
> Task :SuperH:saveSleighArgs
> Task :SwiftDemangler:processResources NO-SOURCE
> Task :SuperH4:ip
> Task :SuperH4:saveSleighArgs
> Task :SystemEmulation:processResources NO-SOURCE
> Task :SwiftDemangler:ip
> Task :TaintAnalysis:processResources NO-SOURCE

> Task :Generic:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :TaintAnalysis:ip
> Task :TI_MSP430:processResources NO-SOURCE
> Task :SystemEmulation:ip
> Task :TI_MSP430:ip
> Task :TI_MSP430:saveSleighArgs
> Task :tricore:processResources NO-SOURCE
> Task :Toy:saveSleighArgs
> Task :Utility:assemble
> Task :tricore:ip
> Task :Utility:ip
> Task :Jython:jythonUnpack
> Task :V850:compileJava NO-SOURCE
> Task :V850:processResources NO-SOURCE
> Task :V850:classes UP-TO-DATE
> Task :V850:jar
> Task :V850:assemble
> Task :V850:ip
> Task :Jython:ip
> Task :tricore:saveSleighArgs
> Task :V850:saveSleighArgs
> Task :SoftwareModeling:ip
> Task :x86:processResources NO-SOURCE
> Task :x86:ip

> Task :VersionTrackingBSim:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :VersionTrackingBSim:ip
> Task :Xtensa:processResources NO-SOURCE
> Task :Xtensa:ip

> Task :WildcardAssembler:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :Xtensa:saveSleighArgs
> Task :WildcardAssembler:ip
> Task :Z80:ip
> Task :DemanglerGnu:CheckToolChain
> Task :x86:saveSleighArgs
> Task :Z80:saveSleighArgs
> Task :8051:zipSourceSubproject NO-SOURCE
> Task :68000:zipSourceSubproject
> Task :AARCH64:zipSourceSubproject
> Task :AnnotationValidator:zipSourceSubproject
> Task :ARM:zipSourceSubproject
> Task :Atmel:zipSourceSubproject
> Task :BSim:zipSourceSubproject

> Task :VersionTracking:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :VersionTracking:ip
> Task :BSimFeatureVisualizer:zipSourceSubproject
> Task :BytePatterns:zipSourceSubproject
> Task :ByteViewer:zipSourceSubproject
> Task :CodeCompare:zipSourceSubproject
> Task :Dalvik:zipSourceSubproject
> Task :DATA:zipSourceSubproject
> Task :DB:zipSourceSubproject
> Task :Debugger:zipSourceSubproject
> Task :DemanglerGnu:compileDemangler_gnu_v2_24Mac_arm_64ExecutableDemangler_gnu_v2_24C
> Task :DemanglerGnu:linkDemangler_gnu_v2_24Mac_arm_64Executable
> Task :Base:zipSourceSubproject
> Task :Generic:classes
> Task :Generic:jar

> Task :DB:compileJava
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/DB/src/main/java/db/FieldIndexTable.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.

> Task :DB:classes
> Task :DB:jar
> Task :DB:assemble

> Task :Gui:compileJava
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :DB:compileTestJava
> Task :DB:testClasses
> Task :DB:testJar
> Task :DemanglerGnu:demangler_gnu_v2_24Mac_arm_64Executable
> Task :DemanglerGnu:compileDemangler_gnu_v2_41Mac_arm_64ExecutableDemangler_gnu_v2_41C
> Task :DemanglerGnu:linkDemangler_gnu_v2_41Mac_arm_64Executable
> Task :DemanglerGnu:buildNatives
> Task :DemanglerGnu:demangler_gnu_v2_41Mac_arm_64Executable

> Task :Generic:compileTestJava
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :DemanglerGnu:compileDemangler_gnu_v2_24Mac_x86_64ExecutableDemangler_gnu_v2_24C
> Task :Debugger-agent-dbgeng:zipSourceSubproject
> Task :DemanglerGnu:linkDemangler_gnu_v2_24Mac_x86_64Executable
> Task :DemanglerGnu:demangler_gnu_v2_24Mac_x86_64Executable
> Task :Debugger-agent-dbgmodel-traceloader:zipSourceSubproject NO-SOURCE
> Task :Debugger-agent-dbgmodel:zipSourceSubproject
> Task :Debugger-agent-frida:zipSourceSubproject
> Task :Debugger-agent-gdb:zipSourceSubproject
> Task :Debugger-api:zipSourceSubproject
> Task :Debugger-agent-lldb:zipSourceSubproject
> Task :Debugger-gadp:zipSourceSubproject
> Task :Debugger-isf:zipSourceSubproject
> Task :Debugger-rmi-trace:zipSourceSubproject
> Task :Debugger-jpda:zipSourceSubproject
> Task :DebugUtils:zipSourceSubproject
> Task :Debugger-swig-lldb:zipSourceSubproject
> Task :DecompilerDependent:zipSourceSubproject
> Task :DMG:zipSourceSubproject NO-SOURCE
> Task :Decompiler:zipSourceSubproject
> Task :eBPF:zipSourceSubproject

> Task :Gui:compileJava
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Gui/src/main/java/ghidra/util/HelpLocation.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.

> Task :Generic:compileTestJava
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Generic/src/test/java/util/CollectionUtilsTest.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.

> Task :Generic:testClasses
> Task :Generic:testJar
> Task :Generic:assemble
> Task :DemanglerGnu:compileDemangler_gnu_v2_41Mac_x86_64ExecutableDemangler_gnu_v2_41C
> Task :Generic:ip
> Task :Emulation:zipSourceSubproject
> Task :Gui:classes
> Task :DemanglerGnu:linkDemangler_gnu_v2_41Mac_x86_64Executable
> Task :DemanglerGnu:demangler_gnu_v2_41Mac_x86_64Executable
> Task :DemanglerGnu:assemble
> Task :Gui:jar
> Task :Gui:assemble
> Task :Docking:zipSourceSubproject
> Task :Framework-AsyncComm:zipSourceSubproject
> Task :FileSystem:zipSourceSubproject
> Task :Framework-Debugging:zipSourceSubproject
> Task :FunctionGraphDecompilerExtension:zipSourceSubproject
> Task :FunctionGraph:zipSourceSubproject

> Task :Help:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.

> Task :FunctionID:zipSourceSubproject
> Task :Help:classes
> Task :Generic:zipSourceSubproject
> Task :GhidraGo:zipSourceSubproject
> Task :Help:jar
> Task :Help:assemble
> Task :GnuDemangler:zipSourceSubproject
> Task :GhidraServer:zipSourceSubproject
> Task :Framework-TraceModeling:zipSourceSubproject
> Task :GraphFunctionCalls:zipSourceSubproject
> Task :GraphServices:zipSourceSubproject
> Task :HCS12:zipSourceSubproject
> Task :Gui:zipSourceSubproject
> Task :Help:zipSourceSubproject
> Task :Jython:zipSourceSubproject
> Task :Graph:zipSourceSubproject
> Task :Loongarch:zipSourceSubproject
> Task :FileFormats:zipSourceSubproject
> Task :MicrosoftDemangler:zipSourceSubproject
> Task :MIPS:zipSourceSubproject
> Task :MicrosoftCodeAnalyzer:zipSourceSubproject
> Task :JVM:zipSourceSubproject
> Task :PIC:zipSourceSubproject
> Task :PowerPC:zipSourceSubproject
> Task :ProgramDiff:zipSourceSubproject
> Task :ProgramGraph:zipSourceSubproject
> Task :MicrosoftDmang:zipSourceSubproject
> Task :Pty:zipSourceSubproject
> Task :Public_Release:zipSourceSubproject NO-SOURCE
> Task :ProposedUtils:zipSourceSubproject
> Task :RISCV:zipSourceSubproject
> Task :Recognizers:zipSourceSubproject
> Task :Sarif:zipSourceSubproject
> Task :SourceCodeLookup:zipSourceSubproject
> Task :Sparc:zipSourceSubproject
> Task :SuperH4:zipSourceSubproject
> Task :SwiftDemangler:zipSourceSubproject
> Task :Project:zipSourceSubproject
> Task :TaintAnalysis:zipSourceSubproject
> Task :SystemEmulation:zipSourceSubproject
> Task :tricore:zipSourceSubproject
> Task :TI_MSP430:zipSourceSubproject
> Task :V850:zipSourceSubproject NO-SOURCE
> Task :Utility:zipSourceSubproject
> Task :VersionTrackingBSim:zipSourceSubproject
> Task :WildcardAssembler:zipSourceSubproject
> Task :x86:zipSourceSubproject
> Task :Xtensa:zipSourceSubproject
> Task :BSimElasticPlugin:processResources NO-SOURCE
> Task :BSimElasticPlugin:copyBSimTask
> Task :BSimElasticPlugin:copyGenericTask
> Task :BSimElasticPlugin:copyUtilityTask
> Task :VersionTracking:zipSourceSubproject
> Task :PDB:zipSourceSubproject
> Task :bundle_examples:processResources NO-SOURCE
> Task :bundle_examples:processScripts_jar1Resources NO-SOURCE
> Task :bundle_examples:processScripts_jar2Resources NO-SOURCE

> Task :Decompiler:buildDecompilerDocumentationPdfs
** Checking if required executables are installed. **
bash: line 3: which: command not found

buildDecompilerDocumentationPdfs: An error occurred with this task. Here is the output:
** Checking if required executables are installed. **
bash: line 3: which: command not found

Skipping task buildDecompilerDocumentationPdfs


> Task :sample:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :sample:zipSourceSubproject

> Task :MachineLearning:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :BSimElasticPlugin:compileElasticPluginJava
> Task :BSimElasticPlugin:processElasticPluginResources NO-SOURCE
> Task :BSimElasticPlugin:elasticPluginClasses
> Task :MachineLearning:zipSourceSubproject
> Task :BSimElasticPlugin:elasticPluginJar
> Task :BSimElasticPlugin:copyElasticJar
> Task :BSimElasticPlugin:copyPropertiesFile
> Task :BSimElasticPlugin:elasticPluginZip
> Task :BSimElasticPlugin:zipSourceSubproject NO-SOURCE
> Task :SleighDevTools:processResources NO-SOURCE
> Task :SleighDevTools:zipSourceSubproject

> Task :SampleTablePlugin:indexHelp
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home

> Task :SampleTablePlugin:zipSourceSubproject
> Task :SoftwareModeling:zipSourceSubproject
> Task :assembleSource
> Task :GnuDisassembler:zipExtensions

> Task :Docking:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Docking/src/main/java/docking/PopupActionManager.java uses or overrides a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :FileSystem:compileJava
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/FileSystem/src/main/java/ghidra/framework/client/HeadlessClientAuthenticator.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.

> Task :Decompiler:compileDecompileMac_arm_64ExecutableDecompileCpp

> Task :Graph:compileJava
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Graph/src/main/java/ghidra/graph/viewer/event/mouse/VertexMouseInfo.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :Project:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Project/src/main/java/ghidra/framework/main/SetToolAssociationsDialog.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :FileFormats:compileLzfseMac_x86_64ExecutableLzfseC
> Task :Decompiler:compileSleighMac_arm_64ExecutableSleighCpp
> Task :Decompiler:compileDecompileMac_x86_64ExecutableDecompileCpp
> Task :Decompiler:compileSleighMac_x86_64ExecutableSleighCpp

> Task :SoftwareModeling:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :FileSystem:classes
> Task :FileSystem:jar
> Task :Graph:classes
> Task :Graph:jar
> Task :Project:classes
> Task :Project:jar
> Task :SoftwareModeling:classes
> Task :Emulation:compileJava

> Task :Project:compileTestJava
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Project/src/test/java/ghidra/framework/model/ProjectLocatorTest.java uses or overrides a deprecated API.
Note: Recompile with -Xlint:deprecation for details.

> Task :Emulation:classes
> Task :SoftwareModeling:jar
> Task :Project:testClasses

> Task :Docking:buildHelpFiles
Picked up JAVA_TOOL_OPTIONS: -Duser.home=/private/tmp/nix-build-ghidra-11.2.1.drv-0/home
INFO  Using log config file: jar:file:/private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Generic/build/libs/Generic.jar!/generic.log4jdev.xml   (LoggingInitialization.java:50) 
INFO  Using log file: /private/tmp/nix-build-ghidra-11.2.1.drv-0/home/Library/helpbuilder/helpbuilder_0.1_NO_RELEASE_location_nix-build-ghidra-11.2.1.drv-0/application.log   (LoggingInitialization.java:51) 
[JavaHelpFilesBuilder] Generating Help Files for: [file:///private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Docking/src/main/help/help/]
[JavaHelpFilesBuilder] Generating map file: file:///private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/Docking/build/help/main/help/Docking_map.xml...
[JavaHelpFilesBuilder] 	finished generating map file
[JavaHelpFilesBuilder] Generating TOC file: Docking_TOC.xml...
[JavaHelpFilesBuilder] 	finished generating TOC file
[JavaHelpFilesBuilder] Done generating help files for module: Docking

> Task :Project:testJar
> Task :Emulation:jar
> Task :Decompiler:linkSleighMac_arm_64Executable
> Task :Decompiler:sleighMac_arm_64Executable
> Task :Docking:buildHelp
> Task :Docking:processResources
> Task :Docking:classes

> Task :Decompiler:linkSleighMac_x86_64Executable FAILED
ld: warning: ignoring file /nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/lib/darwin/libclang_rt.osx.a, building for macOS-x86_64 but attempting to link with file built for Mac Catalyst-arm64
ld: warning: ignoring file /nix/store/86vs8mxfpzzw6vjrqv1ml9734qz83g8h-libcxx-19.1.5/lib/libc++.dylib, building for macOS-x86_64 but attempting to link with file built for macOS-arm64
Undefined symbols for architecture x86_64:
  "std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>::find(char, unsigned long) const", referenced from:
      ghidra::AddrSpaceManager::parseAddressSimple(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) in translate.o
      _main in slgh_compile.o
      ghidra::JoinSpace::decodeAttributes(ghidra::Decoder&, unsigned int&) const in space.o
      ghidra::expand_preprocmacros(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>&) in slghscan.o
      ghidra::preprocess(int, int) in slghscan.o
  "std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>::compare(char const*) const", referenced from:
      ghidra::PcodeLexer::findIdentifier(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) const in pcodeparse.o
      ghidra::PcodeLexer::getNextToken() in pcodeparse.o
      ghidra::get_opcode(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) in opcodes.o
  "std::__1::basic_stringbuf<char, std::__1::char_traits<char>, std::__1::allocator<char>>::str() const", referenced from:
      ghidra::Location::format() const in pcodecompile.o
      ghidra::PackedDecode::readSignedIntegerExpectString(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&, long long) in marshal.o
      ghidra::ConsistencyChecker::dealWithUnnecessaryExt(ghidra::OpTpl*, ghidra::Constructor*) in slgh_compile.o
      ghidra::ConsistencyChecker::dealWithUnnecessaryTrunc(ghidra::OpTpl*, ghidra::Constructor*) in slgh_compile.o
      ghidra::ConsistencyChecker::printOpError(ghidra::OpTpl*, ghidra::Constructor*, int, int, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) in slgh_compile.o
      ghidra::ConsistencyChecker::checkSubtable(ghidra::SubtableSymbol*) in slgh_compile.o
      ghidra::SleighCompile::buildPatterns() in slgh_compile.o
      ...

[TRUNCATED]

ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)


> Task :SoftwareModeling:compileTestJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Framework/SoftwareModeling/src/test/java/ghidra/program/model/StubProgram.java uses or overrides a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.

> Task :Docking:jar

> Task :Base:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use or override a deprecated API that is marked for removal.
Note: Recompile with -Xlint:removal for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':Decompiler:linkSleighMac_x86_64Executable'.
> A build operation failed.
      Linker failed while linking sleigh.
  See the complete log at: file:///private/tmp/nix-build-ghidra-11.2.1.drv-0/source/Ghidra/Features/Decompiler/build/tmp/linkSleighMac_x86_64Executable/output.txt
   > Linker failed while linking sleigh.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.10.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 26s
382 actionable tasks: 382 executed
```
## Additional context

My guess is that Gradle detects that this system is x86_64 compatible and tries to build the x86_64 versions of the tools (even though it logs that it's building mac_arm_64). The Nix-provided /nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/lib/darwin/libclang_rt.osx.a and /nix/store/86vs8mxfpzzw6vjrqv1ml9734qz83g8h-libcxx-19.1.5/lib/libc++.dylib files are not x64_64 compatible, so linking fails.
```
$ lipo -info /nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/lib/darwin/libclang_rt.osx.a /nix/store/86vs8mxfpzzw6vjrqv1ml9734qz83g8h-libcxx-19.1.5/lib/libc++.dylib
Non-fat file: /nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/resource-root/lib/darwin/libclang_rt.osx.a is architecture: arm64
Non-fat file: /nix/store/86vs8mxfpzzw6vjrqv1ml9734qz83g8h-libcxx-19.1.5/lib/libc++.dylib is architecture: arm64
```
I was able to get around this by overriding `gradleFlags` to exclude linking the x86_64 executables that aren't used on aarch64 Macs:
```
(ghidra.overrideAttrs (finalAttrs: previousAttrs: {
  gradleFlags = previousAttrs.gradleFlags ++ [
    "-x" ":Decompiler:linkSleighMac_x86_64Executable"
    "-x" ":Decompiler:linkDecompileMac_x86_64Executable"
  ];
})
```
The code is still compiled for x86_64. It'd be cleaner if all of the x86_64 build were disabled or if the Clang libraries had x86_64 support (other Gradle packages may have a similar problem as long as those libraries are aarch64-only).

There is a ghidra-bin package which doesn't build and therefore doesn't have this problem, but it doesn't have `.withExtensions`.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

## Notify maintainers

@roblabla @vringar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370662
