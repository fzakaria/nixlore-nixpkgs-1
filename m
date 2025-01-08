From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 08:12:59 +0000
Message-ID: <371977.rc1906690004@nixpkgs.nixlore.dev>
In-Reply-To: <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1906690004
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,21 +1,20 @@
> [...]
> -  version = "1.0.0-unstable-2023-09-02";
> +  version = "1.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "DorianRudolph";
> -    repo = pname;
> -    rev = "b15efe85ef1fe50849a33e5919d53d05f4f66090";
> -    hash = "sha256-S0WbqY49nKaBUMWfgDKZxFLJuk7uFcnTfV8s86V0Zxs=";

Please add back the `hash` - build fails without it.
