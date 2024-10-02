From: "byronogis" <byronogis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Wed, 02 Oct 2024 23:13:20 +0000
Message-ID: <289936.c2389952386@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2389952386
X-GitHub-Login: byronogis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a local cache, like .direnv or .devenv etc, that wll causes the flutter in the working folder to be not fresh

> I am still getting this error on flutter v3.24.1. I can see the redirect `settings.gradle` in the nix store under flutter-tools, as well as the created directories under `$HOME/.cache/flutter/nix-flutter-tools-gradle/` but I'm still getting `Failed to create directory '/nix/store/cpgyn3rn3a117nv4s1g7j5ajgbdkplby-flutter-wrapped-3.24.1-sdk-links/packages/flutter_tools/gradle/.gradle/buildOutputCleanup'` when trying to do a gradle sync in a flutter project in Android Studio.
