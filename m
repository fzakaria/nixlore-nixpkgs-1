From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Android Translation Layer
Date: Thu, 31 Oct 2024 08:01:33 +0000
Message-ID: <312040.c2449263830@nixpkgs.nixlore.dev>
In-Reply-To: <312040@nixpkgs.nixlore.dev>
References: <312040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312040#issuecomment-2449263830
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my progress so far: https://gist.github.com/balsoft/8fdb414c8c29095faeb6ae3220171268

It builds and runs a couple of [sample apps](https://gitlab.com/android_translation_layer/atl_test_apks) (com.ashwin.example.accelerometerdemo.apk, demo_app.apk, glmark2.apk, org.happysanta.gd_29.apk, views_widgets_samples_flower_finder.apk) and NewPipe (but there's no networking). Most other apps crash with different errors. I suspect at some point I'll give up and put it in `buildFHSEnv`, but unfortunately just doing that doesn't help either.

If you're willing to help, join [#android-translation-layer:matrix.org](https://matrix.to/#/#android-translation-layer:matrix.org) and ping `@balsoft:balsoft.ru`
