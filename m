From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Tue, 04 Jun 2024 04:34:39 +0000
Message-ID: <316647.c2146587576@nixpkgs.nixlore.dev>
In-Reply-To: <316647@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#issuecomment-2146587576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[INFO] 
[INFO] --- enforcer:3.4.1:enforce (enforce-maven) @ protege-editor-core ---
[INFO] Rule 1: org.apache.maven.enforcer.rules.RequirePluginVersions passed
[INFO] 
[INFO] --- resources:3.3.1:resources (default-resources) @ protege-editor-core ---
[INFO] Copying 188 resources from src/main/resources to target/classes
[INFO] 
[INFO] --- compiler:3.13.0:compile (default-compile) @ protege-editor-core ---
[INFO] Recompiling the module because of changed dependency.
[INFO] Compiling 276 source files with javac [debug release 11] to target/classes
[WARNING] Supported source version 'RELEASE_8' from annotation processor 'org.glassfish.corba.annotation.processing.ExceptionWrapperProcessor' less than -source '11'
[INFO] /nix/tmp/nix-build-protege-5.6.4-maven-deps.drv-0/source/protege-editor-core/src/main/java/org/protege/editor/core/ui/workspace/Workspace.java: Some input files use or override a deprecated API.
[INFO] /nix/tmp/nix-build-protege-5.6.4-maven-deps.drv-0/source/protege-editor-core/src/main/java/org/protege/editor/core/ui/workspace/Workspace.java: Recompile with -Xlint:deprecation for details.
[INFO] /nix/tmp/nix-build-protege-5.6.4-maven-deps.drv-0/source/protege-editor-core/src/main/java/org/protege/editor/core/plugin/PluginUtilities.java: Some input files use unchecked or unsafe operations.
[INFO] /nix/tmp/nix-build-protege-5.6.4-maven-deps.drv-0/source/protege-editor-core/src/main/java/org/protege/editor/core/plugin/PluginUtilities.java: Recompile with -Xlint:unchecked for details.
[INFO] 
[INFO] --- resources:3.3.1:testResources (default-testResources) @ protege-editor-core ---
[INFO] skip non existing resourceDirectory /nix/tmp/nix-build-protege-5.6.4-maven-deps.drv-0/source/protege-editor-core/src/test/resources
[INFO] 
[INFO] --- compiler:3.13.0:testCompile (default-testCompile) @ protege-editor-core ---
[INFO] Recompiling the module because of changed dependency.
[INFO] Compiling 4 source files with javac [debug release 11] to target/test-classes
[WARNING] Supported source version 'RELEASE_8' from annotation processor 'org.glassfish.corba.annotation.processing.ExceptionWrapperProcessor' less than -source '11'
[INFO] 
[INFO] --- surefire:3.2.5:test (default-test) @ protege-editor-core ---
[INFO] Using auto detected provider org.apache.maven.surefire.junit4.JUnit4Provider
[INFO] 
[INFO] -------------------------------------------------------
[INFO]  T E S T S
[INFO] -------------------------------------------------------
[INFO] Running org.protege.editor.core.platform.apple.MacUIUtil_TestCase
[WARNING] Tests run: 3, Failures: 0, Errors: 0, Skipped: 3, Time elapsed: 0.056 s -- in org.protege.editor.core.platform.apple.MacUIUtil_TestCase
[INFO] Running org.protege.editor.core.prefs.PreferencesTest
Jun 04, 2024 4:22:11 AM java.util.prefs.FileSystemPreferences$1 run
WARNING: Couldn't create user preferences directory. User preferences are unusable.
Jun 04, 2024 4:22:11 AM java.util.prefs.FileSystemPreferences$1 run
WARNING: java.io.IOException: No such file or directory
Jun 04, 2024 4:22:12 AM java.util.prefs.FileSystemPreferences checkLockFile0ErrorCode
WARNING: Could not lock User prefs.  Unix error code 2.
[ERROR] Tests run: 1, Failures: 0, Errors: 1, Skipped: 0, Time elapsed: 1.677 s <<< FAILURE! -- in org.protege.editor.core.prefs.PreferencesTest
[ERROR] org.protege.editor.core.prefs.PreferencesTest.testClearStringList -- Time elapsed: 1.674 s <<< ERROR!
java.lang.RuntimeException: java.util.prefs.BackingStoreException: Couldn't get file lock.
	at org.protege.editor.core.prefs.JavaBackedPreferencesImpl.clear(JavaBackedPreferencesImpl.java:42)
	at org.protege.editor.core.prefs.PreferencesTest.testClearStringList(PreferencesTest.java:18)
	at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
	at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
	at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
	at java.base/java.lang.reflect.Method.invoke(Method.java:566)
	at org.junit.runners.model.FrameworkMethod$1.runReflectiveCall(FrameworkMethod.java:59)
	at org.junit.internal.runners.model.ReflectiveCallable.run(ReflectiveCallable.java:12)
	at org.junit.runners.model.FrameworkMethod.invokeExplosively(FrameworkMethod.java:56)
	at org.junit.internal.runners.statements.InvokeMethod.evaluate(InvokeMethod.java:17)
	at org.junit.runners.ParentRunner$3.evaluate(ParentRunner.java:306)
	at org.junit.runners.BlockJUnit4ClassRunner$1.evaluate(BlockJUnit4ClassRunner.java:100)
	at org.junit.runners.ParentRunner.runLeaf(ParentRunner.java:366)
	at org.junit.runners.BlockJUnit4ClassRunner.runChild(BlockJUnit4ClassRunner.java:103)
	at org.junit.runners.BlockJUnit4ClassRunner.runChild(BlockJUnit4ClassRunner.java:63)
	at org.junit.runners.ParentRunner$4.run(ParentRunner.java:331)
	at org.junit.runners.ParentRunner$1.schedule(ParentRunner.java:79)
	at org.junit.runners.ParentRunner.runChildren(ParentRunner.java:329)
	at org.junit.runners.ParentRunner.access$100(ParentRunner.java:66)
	at org.junit.runners.ParentRunner$2.evaluate(ParentRunner.java:293)
	at org.junit.runners.ParentRunner$3.evaluate(ParentRunner.java:306)
	at org.junit.runners.ParentRunner.run(ParentRunner.java:413)
	at org.apache.maven.surefire.junit4.JUnit4Provider.execute(JUnit4Provider.java:316)
	at org.apache.maven.surefire.junit4.JUnit4Provider.executeWithRerun(JUnit4Provider.java:240)
	at org.apache.maven.surefire.junit4.JUnit4Provider.executeTestSet(JUnit4Provider.java:214)
	at org.apache.maven.surefire.junit4.JUnit4Provider.invoke(JUnit4Provider.java:155)
	at org.apache.maven.surefire.booter.ForkedBooter.runSuitesInProcess(ForkedBooter.java:385)
	at org.apache.maven.surefire.booter.ForkedBooter.execute(ForkedBooter.java:162)
	at org.apache.maven.surefire.booter.ForkedBooter.run(ForkedBooter.java:507)
	at org.apache.maven.surefire.booter.ForkedBooter.main(ForkedBooter.java:495)
Caused by: java.util.prefs.BackingStoreException: Couldn't get file lock.
	at java.prefs/java.util.prefs.FileSystemPreferences.removeNode(FileSystemPreferences.java:690)
	at org.protege.editor.core.prefs.JavaBackedPreferencesImpl.clear(JavaBackedPreferencesImpl.java:38)
	... 29 more

[INFO] Running org.protege.editor.core.ui.menu.PopupMenuId_TestCase
[INFO] Tests run: 10, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.027 s -- in org.protege.editor.core.ui.menu.PopupMenuId_TestCase
[INFO] Running org.protege.editor.core.util.StringAbbreviator_TestCase
[INFO] Tests run: 10, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.004 s -- in org.protege.editor.core.util.StringAbbreviator_TestCase
[INFO] 
[INFO] Results:
[INFO] 
[ERROR] Errors: 
[ERROR]   PreferencesTest.testClearStringList:18 ? Runtime java.util.prefs.BackingStoreException: Couldn't get file lock.
[INFO] 
[ERROR] Tests run: 24, Failures: 0, Errors: 1, Skipped: 3
[INFO] 
[INFO] ------------------------------------------------------------------------
[INFO] Reactor Summary for protege-parent 5.6.4:
[INFO] 
[INFO] protege-parent ..................................... SUCCESS [  1.474 s]
[INFO] protege-launcher ................................... SUCCESS [ 24.004 s]
[INFO] protege-common ..................................... SUCCESS [  0.973 s]
[INFO] protege-editor-core ................................ FAILURE [  6.604 s]
[INFO] protege-editor-owl ................................. SKIPPED
[INFO] protege-desktop .................................... SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  44.591 s
[INFO] Finished at: 2024-06-04T04:22:14Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-surefire-plugin:3.2.5:test (default-test) on project protege-editor-core: 
[ERROR] 
[ERROR] Please refer to /nix/tmp/nix-build-protege-5.6.4-maven-deps.drv-0/source/protege-editor-core/target/surefire-reports for the individual test results.
[ERROR] Please refer to dump files (if any exist) [date].dump, [date]-jvmRun[N].dump and [date].dumpstream.
[ERROR] -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR] 
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
[ERROR] 
[ERROR] After correcting the problems, you can resume the build with the command
[ERROR]   mvn <args> -rf :protege-editor-core
```
But in the 2nd attempt it didn't fail... Something there is a bit flaky I suppose.

Other then that GUI seemed to work fine.
