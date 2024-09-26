From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] light: fetch source from gitlab
Date: Thu, 26 Sep 2024 19:55:07 +0000
Message-ID: <344563.rc1777662629@nixpkgs.nixlore.dev>
In-Reply-To: <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
References: <344563@nixpkgs.nixlore.dev> <344563.patch.7edefa553108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344563#discussion_r1777662629
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/light/default.nix b/pkgs/os-specific/linux/light/default.nix
> @@ -36,7 +43,10 @@ stdenv.mkDerivation rec {
>      homepage = "https://haikarainen.github.io/light/";

homepage should be updated accordingly.
