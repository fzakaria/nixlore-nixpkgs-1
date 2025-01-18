From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Sat, 18 Jan 2025 00:01:45 +0000
Message-ID: <371977.rc1920884991@nixpkgs.nixlore.dev>
In-Reply-To: <371977.rc1920771506@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.rc1920771506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1920884991
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,21 +1,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "DorianRudolph";
> -    repo = pname;
> -    rev = "b15efe85ef1fe50849a33e5919d53d05f4f66090";
> -    hash = "sha256-S0WbqY49nKaBUMWfgDKZxFLJuk7uFcnTfV8s86V0Zxs=";
> +    repo = "sirula";
> +    rev = "f4da8f5fe50c367e7684334c31ec65fc0fe6997c";

+1, change this to tag.
