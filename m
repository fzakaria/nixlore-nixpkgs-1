From: "Mouwrice" <Mouwrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Sat, 08 Mar 2025 19:38:11 +0000
Message-ID: <289936.c2708461980@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2708461980
X-GitHub-Login: Mouwrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I make the gradle project in the nix store `[...]flutter-wrapped-3.27.1-sdk-links/packages/flutter_tools/gradle` writeable for the user (just as a test), I get the following error:
```
Build not found: BuildId(buildRoot=/var/home/mouwrice/.cache/flutter/nix-flutter-tools-gradle/cb4b5fff73) 
available builds {BuildId(buildRoot=/var/home/mouwrice/Documents/plan-a/app-child/android)=:, BuildId(buildRoot=/nix/store/nir2w2fd8xj3i45gmqbbqbcm4kivf1j4-flutter-wrapped-3.27.1-sdk-links/packages/flutter_tools/gradle)=:gradle}
```
So there must still be something going wrong with the nix-flutter-tools-gradle thingy?
