From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yaac
Date: Fri, 28 Feb 2025 22:41:31 +0000
Message-ID: <385705.c2691667753@nixpkgs.nixlore.dev>
In-Reply-To: <385705@nixpkgs.nixlore.dev>
References: <385705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385705#issuecomment-2691667753
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to compile it locally, but its very outdated
```command
[INFO] Scanning for projects...
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Build Order:
[INFO]
[INFO] YAAC (Yet Another APRS Client)                                     [pom]
[INFO] bootstrap                                                          [jar]
[INFO] YAAC                                                               [jar]
[INFO] upgrade                                                            [jar]
[INFO] cleaner                                                            [jar]
[INFO] sampleplugin                                                       [jar]
[INFO] adsbdecoder                                                        [jar]
[INFO] aprsispseudoserver                                                 [jar]
[INFO] bikestats                                                          [jar]
[INFO] callsigndb                                                         [jar]
[INFO] demo                                                               [jar]
[INFO] madispost                                                          [jar]
[INFO] ms150utils                                                         [jar]
[INFO] addressdb                                                          [jar]
[INFO] repeaterfinder                                                     [jar]
[INFO] smallscreen                                                        [jar]
[INFO] sounds                                                             [jar]
[INFO] telemetryalarmplugin                                               [jar]
[INFO] weatheralert                                                       [jar]
[INFO] aisdecoder                                                         [jar]
[INFO] RXTXcomm                                                           [jar]
[INFO] legacyrxtx                                                         [jar]
[INFO] arednobjects                                                       [jar]
[INFO] dynamicobjects                                                     [jar]
[INFO] pbbs                                                               [jar]
[INFO] p2timeslot                                                         [jar]
[INFO] eventlogger                                                        [jar]
[INFO] marineports                                                        [jar]
[INFO] rvtelemetry                                                        [jar]
[INFO] debug                                                              [jar]
[INFO] tak                                                                [jar]
[INFO] YAAC Distro                                                        [pom]
[INFO]
[INFO] ------------------------< org.ka2ddo.yaac:yaac >------------------------
[INFO] Building YAAC (Yet Another APRS Client) 1.0beta                   [1/32]
[INFO]   from pom.xml
[INFO] --------------------------------[ pom ]---------------------------------
[INFO]
[INFO] ---------------------< org.ka2ddo.yaac:bootstrap >----------------------
[INFO] Building bootstrap 1.0beta                                        [2/32]
[INFO]   from bootstrap/pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[INFO]
[INFO] --- resources:3.3.1:resources (default-resources) @ bootstrap ---
[INFO] Copying 3 resources from src/main/resources to target/classes
[INFO]
[INFO] --- compiler:2.0.2:compile (default-compile) @ bootstrap ---
[INFO] Compiling 5 source files to /home/lucy/pkgs/yaac/yaac/bootstrap/target/classes
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Summary:
[INFO]
[INFO] YAAC (Yet Another APRS Client) 1.0beta ............. SUCCESS [  0.002 s]
[INFO] bootstrap 1.0beta .................................. FAILURE [  0.282 s]
[INFO] YAAC 1.0beta ....................................... SKIPPED
[INFO] upgrade 1.0beta .................................... SKIPPED
[INFO] cleaner 1.0beta .................................... SKIPPED
[INFO] sampleplugin V0.1 .................................. SKIPPED
[INFO] adsbdecoder V0.6b .................................. SKIPPED
[INFO] aprsispseudoserver V0.9a ........................... SKIPPED
[INFO] bikestats V0.3 ..................................... SKIPPED
[INFO] callsigndb V0.8 .................................... SKIPPED
[INFO] demo V0.5f ......................................... SKIPPED
[INFO] madispost V0.4 ..................................... SKIPPED
[INFO] ms150utils V0.1 .................................... SKIPPED
[INFO] addressdb V0.0 ..................................... SKIPPED
[INFO] repeaterfinder V0.16 ............................... SKIPPED
[INFO] smallscreen V0.9m .................................. SKIPPED
[INFO] sounds V1.2.3 ...................................... SKIPPED
[INFO] telemetryalarmplugin V0.4v ......................... SKIPPED
[INFO] weatheralert V0.04 ................................. SKIPPED
[INFO] aisdecoder V0.7a ................................... SKIPPED
[INFO] RXTXcomm 2.2pre2 ................................... SKIPPED
[INFO] legacyrxtx V0.3b ................................... SKIPPED
[INFO] arednobjects V0.8e ................................. SKIPPED
[INFO] dynamicobjects V0.9a ............................... SKIPPED
[INFO] pbbs V0.3 .......................................... SKIPPED
[INFO] p2timeslot V0.0 .................................... SKIPPED
[INFO] eventlogger V0.1 ................................... SKIPPED
[INFO] marineports V0.1d .................................. SKIPPED
[INFO] rvtelemetry V0.0 ................................... SKIPPED
[INFO] debug V0.1 ......................................... SKIPPED
[INFO] tak V0.2a .......................................... SKIPPED
[INFO] YAAC Distro 1.0beta ................................ SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.411 s
[INFO] Finished at: 2025-02-28T23:40:46+01:00
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-compiler-plugin:2.0.2:compile (default-compile) on project bootstrap: Compilation failure: Compilation failure:
[ERROR] error: Source option 7 is no longer supported. Use 8 or later.
[ERROR] error: Target option 7 is no longer supported. Use 8 or later.
[ERROR] -> [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
[ERROR]
[ERROR] After correcting the problems, you can resume the build with the command
[ERROR]   mvn <args> -rf :bootstrap
```
