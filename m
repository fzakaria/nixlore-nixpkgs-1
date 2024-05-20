From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftop: 0.4.2 -> 0.5.1
Date: Mon, 20 May 2024 20:18:21 +0000
Message-ID: <312682.rc1607234140@nixpkgs.nixlore.dev>
In-Reply-To: <312682.patch.050424e840d7@nixpkgs.nixlore.dev>
References: <312682@nixpkgs.nixlore.dev> <312682.patch.050424e840d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312682#discussion_r1607234140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
> @@ -1,24 +1,27 @@
> [...]
> +let
>    pname = "bpftop";
> -  version = "0.4.2";
> -
> +  version = "0.5.1";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;

Changing that is a bit pointless but whatever
