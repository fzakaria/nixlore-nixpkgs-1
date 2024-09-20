From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: include dart SDK builder by default
Date: Fri, 20 Sep 2024 20:23:24 +0000
Message-ID: <343337.c2364563840@nixpkgs.nixlore.dev>
In-Reply-To: <343337@nixpkgs.nixlore.dev>
References: <343337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343337#issuecomment-2364563840
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, [this is where the SDK is actually handled](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix#L83-L96)

I get it, what I don't get is how my [original attempt](https://github.com/NixOS/nixpkgs/commit/15106e366b73b2d3a46b6d3af1c494b306b139d1) at this resulted in a build failure for `musicpod`, which was also the only package that was modified according to `nixpkgs-review`.

I assume we would prefer not to have duplicates of the dart sdkSourceBuilder.
