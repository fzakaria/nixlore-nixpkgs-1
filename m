From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clever-tools: missing argument for autocomplete scripts
Date: Wed, 10 Jul 2024 12:10:06 +0000
Message-ID: <326039.rc1672152243@nixpkgs.nixlore.dev>
In-Reply-To: <326039.rc1671796467@nixpkgs.nixlore.dev>
References: <326039@nixpkgs.nixlore.dev> <326039.rc1671796467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326039#discussion_r1672152243
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -27,8 +27,8 @@ buildNpmPackage rec {
>  
>    postInstall = ''

Didn't know that but it makes sense, thanks!
