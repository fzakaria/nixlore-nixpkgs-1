From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: unstable-2021-06-15 -> unstable-2023-11-18
Date: Thu, 04 Jan 2024 10:20:33 +0000
Message-ID: <278661.rc1441574798@nixpkgs.nixlore.dev>
In-Reply-To: <278661.patch.6ccbb18775ae@nixpkgs.nixlore.dev>
References: <278661@nixpkgs.nixlore.dev> <278661.patch.6ccbb18775ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278661#discussion_r1441574798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -1,24 +1,24 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "rpav";
>      repo = "c2ffi";
> -    rev = "f50243926a0afb589de1078a073ac08910599582";
> -    sha256 = "UstGicFzFY0/Jge5HGYTPwYSnh9OUBY5346ObZYfR54=";
> +    rev = "097cbe61ca02dc79ea60859aa056975131a9d985";
> +    sha256 = "sha256-pflolW5OoEkVDozy4cjCdUIVxgE/SfVKIhQyNBDhENc=";

```suggestion
    hash = "sha256-pflolW5OoEkVDozy4cjCdUIVxgE/SfVKIhQyNBDhENc=";
```
