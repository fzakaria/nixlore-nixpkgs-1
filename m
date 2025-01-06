From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jwt-cli: refactor
Date: Mon, 06 Jan 2025 01:48:37 +0000
Message-ID: <371254.rc1903412518@nixpkgs.nixlore.dev>
In-Reply-To: <371254.patch.3441c3be20d3@nixpkgs.nixlore.dev>
References: <371254@nixpkgs.nixlore.dev> <371254.patch.3441c3be20d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371254#discussion_r1903412518
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jwt-cli/default.nix b/pkgs/tools/security/jwt-cli/default.nix
> @@ -41,7 +41,8 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {

add update script

`passthru.updateScript = nix-update-script {};`
