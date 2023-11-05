From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: init at 2023_11_10
Date: Sun, 05 Nov 2023 16:59:07 +0000
Message-ID: <265409.rc1382610046@nixpkgs.nixlore.dev>
In-Reply-To: <265409.r1714020579@nixpkgs.nixlore.dev>
References: <265409@nixpkgs.nixlore.dev> <265409.r1714020579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265409#discussion_r1382610046
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/passt/default.nix b/pkgs/os-specific/linux/passt/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, pkg-config }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "passt";
> +  version = "0.2023_10_04";
> +  src = builtins.fetchGit {

```suggestion
  src = fetchgit {
```
