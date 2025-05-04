From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] example-robot-data: submodule is no longer required
Date: Sun, 04 May 2025 09:47:04 +0000
Message-ID: <395461.rc2072571560@nixpkgs.nixlore.dev>
In-Reply-To: <395461.rc2072365833@nixpkgs.nixlore.dev>
References: <395461@nixpkgs.nixlore.dev> <395461.rc2072365833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395461#discussion_r2072571560
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/example-robot-data/package.nix b/pkgs/by-name/ex/example-robot-data/package.nix
> @@ -17,8 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "Gepetto";
>      repo = "example-robot-data";
>      rev = "v${finalAttrs.version}";

Yep, thanks !
