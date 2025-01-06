From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authoscope: refactor
Date: Mon, 06 Jan 2025 01:52:32 +0000
Message-ID: <371250.rc1903422288@nixpkgs.nixlore.dev>
In-Reply-To: <371250.patch.5fd77b8b0619@nixpkgs.nixlore.dev>
References: <371250@nixpkgs.nixlore.dev> <371250.patch.5fd77b8b0619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371250#discussion_r1903422288
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/authoscope/default.nix b/pkgs/tools/security/authoscope/default.nix
> @@ -45,7 +45,8 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {

passthru.updateScript, nix-update-script
