From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Tue, 15 Jul 2025 20:03:54 +0000
Message-ID: <425529.c3075344973@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3075344973
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for quick response!
It builds for me, however I can't start Pycharm due to some weird internal error:
```
**Start Failed**

Internal error

java.lang.RuntimeException: Fontconfig head is null, check your fonts or fonts configuration
        at java.desktop/sun.awt.FontConfiguration.getVersion(FontConfiguration.java:1263)
        at java.desktop/sun.awt.FontConfiguration.readFontConfigFile(FontConfiguration.java:221)
        at java.desktop/sun.awt.FontConfiguration.init(FontConfiguration.java:105)
        at java.desktop/sun.awt.X11FontManager.createFontConfiguration(X11FontManager.java:704)
        at java.desktop/sun.font.SunFontManager$2.run(SunFontManager.java:381)
        at java.desktop/sun.font.SunFontManager$2.run(SunFontManager.java:343)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:319)
        at java.desktop/sun.font.SunFontManager.<init>(SunFontManager.java:343)
        at java.desktop/sun.awt.FcFontManager.<init>(FcFontManager.java:33)
        at java.desktop/sun.awt.X11FontManager.<init>(X11FontManager.java:58)
        at java.desktop/sun.font.PlatformFontInfo.createFontManager(PlatformFontInfo.java:37)
        at java.desktop/sun.font.FontManagerFactory.getInstance(FontManagerFactory.java:51)
        at java.desktop/java.awt.Font.getFont2D(Font.java:569)
        at java.desktop/java.awt.Font.getFamily(Font.java:1494)
        at java.desktop/java.awt.Font.getFamily_NoClientCode(Font.java:1468)
        at java.desktop/java.awt.Font.getFamily(Font.java:1460)
        at com.intellij.platform.ide.bootstrap.UiKt$initUi$preloadFontJob$1.invokeSuspend(ui.kt:57)
        at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
        at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:104)
        at kotlinx.coroutines.internal.SoftLimitedDispatcher$Worker.run(SoftLimitedDispatcher.kt:125)
        at kotlinx.coroutines.scheduling.TaskImpl.run(Tasks.kt:99)
        at kotlinx.coroutines.scheduling.CoroutineScheduler.runSafely(CoroutineScheduler.kt:608)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.executeTask(CoroutineScheduler.kt:873)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.runWorker(CoroutineScheduler.kt:763)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.run(CoroutineScheduler.kt:750)

-----
JRE: 21.0.6+6-nixos amd64 (JetBrains s.r.o.)
/nix/store/ackiljgzdv32r8qf43cph9w12i0zaa84-jetbrains-jdk-jcef-21.0.6-b895.109/lib/openjdk
```
It might be issue with my setup, have you tried running some IDE with these changes?
