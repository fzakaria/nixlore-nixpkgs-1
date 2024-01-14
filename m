From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Sun, 14 Jan 2024 07:10:18 +0000
Message-ID: <267176.c1890868322@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-1890868322
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my error :)
```
~ ➤ android-studio
CompileCommand: exclude com/intellij/openapi/vfs/impl/FilePartNodeRoot.trieDescend bool exclude = true
2024-01-14 07:07:06,590 [    564]   WARN - #c.i.o.v.n.p.l.VfsLog - VFS Log version differs from the implementation version: log null vs implementation -43
2024-01-14 07:07:06,823 [    797]   WARN - #c.i.o.a.i.ActionManagerImpl - keymap "VSCode" not found PluginDescriptor(name=Terminal, id=org.jetbrains.plugins.terminal, descriptorPath=plugin.xml, path=/nix/store/51qj1qsns3arj8lj3izngkb7vxk1zcnw-android-studio-stable-2023.1.1.26-unwrapped/plugins/terminal, version=231.9392.1.2311.11076708, package=null, isBundled=true)
2024-01-14 07:07:06,907 [    881]   WARN - #c.i.n.i.NotificationGroupManagerImpl - Notification group Logcat is already registered (group=com.intellij.notification.NotificationGroup@4193f6c6). Plugin descriptor: PluginDescriptor(name=Android, id=org.jetbrains.android, descriptorPath=plugin.xml, path=/nix/store/51qj1qsns3arj8lj3izngkb7vxk1zcnw-android-studio-stable-2023.1.1.26-unwrapped/plugins/android, version=231.9392.1.2311.11076708, package=null, isBundled=true)
2024-01-14 07:07:12,285 [   6259]   WARN - #com.android.ddmlib - * daemon not running; starting now at tcp:5037
2024-01-14 07:07:12,532 [   6506]   WARN - #com.android.ddmlib - * daemon started successfully
2024-01-14 07:07:15,010 [   8984] SEVERE - Emulator: Pixel 7 API 34 - Emulator terminated with exit code 1
java.lang.Throwable: Emulator terminated with exit code 1
        at com.intellij.openapi.diagnostic.Logger.error(Logger.java:202)
        at com.android.tools.idea.avdmanager.EmulatorProcessHandler$ConsoleListener.onTextAvailable(EmulatorProcessHandler.kt:89)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
        at java.base/java.lang.reflect.Method.invoke(Method.java:568)
        at com.intellij.execution.process.ProcessHandler$2.invoke(ProcessHandler.java:252)
        at jdk.proxy2/jdk.proxy2.$Proxy36.onTextAvailable(Unknown Source)
        at com.intellij.execution.process.ProcessHandler.notifyTextAvailable(ProcessHandler.java:226)
        at com.intellij.execution.process.ProcessTerminatedListener.processTerminated(ProcessTerminatedListener.java:56)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
        at java.base/java.lang.reflect.Method.invoke(Method.java:568)
        at com.intellij.execution.process.ProcessHandler$2.invoke(ProcessHandler.java:252)
        at jdk.proxy2/jdk.proxy2.$Proxy36.processTerminated(Unknown Source)
        at com.intellij.execution.process.ProcessHandler.lambda$notifyTerminated$2(ProcessHandler.java:210)
        at com.intellij.execution.process.ProcessHandler$TasksRunner.execute(ProcessHandler.java:285)
        at com.intellij.execution.process.ProcessHandler.notifyTerminated(ProcessHandler.java:193)
        at com.intellij.execution.process.ProcessHandler.notifyProcessTerminated(ProcessHandler.java:189)
        at com.intellij.execution.process.BaseProcessHandler.onOSProcessTerminated(BaseProcessHandler.java:61)
        at com.intellij.execution.process.BaseOSProcessHandler$1.lambda$startNotified$0(BaseOSProcessHandler.java:84)
        at com.intellij.execution.process.ProcessWaitFor.lambda$new$0(ProcessWaitFor.java:45)
        at com.intellij.util.ConcurrencyUtil.runUnderThreadName(ConcurrencyUtil.java:227)
        at com.intellij.execution.process.ProcessWaitFor.lambda$new$1(ProcessWaitFor.java:23)
        at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:539)
        at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:702)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:699)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:399)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:699)
        at java.base/java.lang.Thread.run(Thread.java:833)
2024-01-14 07:07:15,014 [   8988] SEVERE - Emulator: Pixel 7 API 34 - Android Studio Hedgehog | 2023.1.1  Build #AI-231.9392.1.2311.11076708
2024-01-14 07:07:15,014 [   8988] SEVERE - Emulator: Pixel 7 API 34 - JDK: 17.0.7; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2024-01-14 07:07:15,015 [   8989] SEVERE - Emulator: Pixel 7 API 34 - OS: Linux
2024-01-14 07:07:15,017 [   8991]   WARN - #c.i.u.j.JBCefApp - JCefAppConfig.class is not from a JBR module, url: jar:file:/nix/store/51qj1qsns3arj8lj3izngkb7vxk1zcnw-android-studio-stable-2023.1.1.26-unwrapped/lib/app.jar!/com/jetbrains/cef/JCefAppConfig.class (Use JBR bundled with the IDE)

```
