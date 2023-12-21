From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aacgain: use submodules, fix build, update
Date: Thu, 21 Dec 2023 04:30:44 +0000
Message-ID: <275682.rc1433474646@nixpkgs.nixlore.dev>
In-Reply-To: <275682.patch.a8629016228e@nixpkgs.nixlore.dev>
References: <275682@nixpkgs.nixlore.dev> <275682.patch.a8629016228e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275682#discussion_r1433474646
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -5,27 +5,20 @@
> [...]
> -, faad2
> -, mp4v2
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "aacgain";
> -  version = "2.0.0";
> +  version = "2.0.0-2022-07-12";

```suggestion
  version = "2.0.0-unstable-2022-07-12";
```
