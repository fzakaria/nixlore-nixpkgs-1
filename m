From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnsproxy: 0.54.0 -> 0.65.0
Date: Wed, 14 Feb 2024 00:16:31 +0000
Message-ID: <288686.rc1488743966@nixpkgs.nixlore.dev>
In-Reply-To: <288686.patch.1c7ec861d1de@nixpkgs.nixlore.dev>
References: <288686@nixpkgs.nixlore.dev> <288686.patch.1c7ec861d1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288686#discussion_r1488743966
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.65.0";
>  
>    src = fetchFromGitHub {
>      owner = "AdguardTeam";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-wA88v8zF5sq3NQwKh8g4k/COviuaegGn6bBTzBMcdGM=";
> +    sha256 = "sha256-TE33gwEfOLWa32lHM7gWsrtUsVX0B5pWtxMfyD36AyQ=";

```suggestion
    hash = "sha256-TE33gwEfOLWa32lHM7gWsrtUsVX0B5pWtxMfyD36AyQ=";
```
