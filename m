From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-tb-profiler: 0.3.1 -> 0.4.0
Date: Tue, 22 Oct 2024 16:00:24 +0000
Message-ID: <350261.rc1811004733@nixpkgs.nixlore.dev>
In-Reply-To: <350261.patch.74561ffeac40@nixpkgs.nixlore.dev>
References: <350261@nixpkgs.nixlore.dev> <350261.patch.74561ffeac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350261#discussion_r1811004733
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-tb-profiler/default.nix b/pkgs/development/python-modules/torch-tb-profiler/default.nix
> @@ -1,32 +1,31 @@
> [...]
> -
>  let
> -  version = "0.3.1";
> +  version = "0.4.0";
>    repo = fetchFromGitHub {
>      owner = "pytorch";
>      repo = "kineto";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
while we're here
