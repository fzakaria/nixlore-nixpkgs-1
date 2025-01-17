From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Fri, 17 Jan 2025 21:10:41 +0000
Message-ID: <371977.rc1920771506@nixpkgs.nixlore.dev>
In-Reply-To: <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1920771506
X-GitHub-Login: eveeifyeve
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

```suggestion
    tag = "v${version}";
```

Why can't this be a tagged version? There is a tag in [the main repo](https://github.com/DorianRudolph/sirula/tags)
