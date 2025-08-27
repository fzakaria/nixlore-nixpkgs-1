From: "oliverbergq" <oliverbergq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Wed, 27 Aug 2025 15:48:45 +0000
Message-ID: <402297.c3228749160@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-3228749160
X-GitHub-Login: oliverbergq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it works to put `android.aapt2FromMavenOverride=/nix/store/<hash>-android-sdk-env/share/android-sdk/build-tools/35.0.0/aapt2` into _`gradle.properties`_ , but of course that misses the point of it being a setting local to the environment. Neither approach – `GRADLE_OPTS` nor `local.properties` – works for me.
