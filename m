From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:58:49 +0000
Message-ID: <272380.rc1428622057@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.dcf6957b3222@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.dcf6957b3222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428622057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jd-gui/default.nix b/pkgs/tools/security/jd-gui/default.nix
> @@ -7,74 +7,23 @@
> [...]
>  , runtimeShell
>  }:
>  
>  let
>    pname = "jd-gui";
>    version = "1.6.6";
>  
> +  name = "${pname}-${version}";

we should stop constructing name here but that's something for a next PR
