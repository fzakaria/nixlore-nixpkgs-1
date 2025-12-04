From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Thu, 04 Dec 2025 16:53:11 +0000
Message-ID: <402297.c3613218921@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-3613218921
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until #449037 lands, passing `$GRADLE_OPTS` as args seems to work, e.g.:

```sh
gradle assembleDebug -Dorg.gradle.project.android.aapt2FromMavenOverride=$ANDROID_SDK_ROOT/build-tools/36.0.0/aapt2
```
