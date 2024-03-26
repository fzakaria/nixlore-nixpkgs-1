From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set OMP_NUM_THREADS=1 by default
Date: Tue, 26 Mar 2024 07:01:31 +0000
Message-ID: <299008.rc1538679052@nixpkgs.nixlore.dev>
In-Reply-To: <299008.patch.70fa188e175a@nixpkgs.nixlore.dev>
References: <299008@nixpkgs.nixlore.dev> <299008.patch.70fa188e175a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299008#discussion_r1538679052
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -199,6 +201,20 @@ in
>      };
>  
>      package = mkPackageOption pkgs "paperless-ngx" { };
> +
> +    opemMPThreadingWorkaround = mkEnableOption ''

```suggestion
    openMPThreadingWorkaround = mkEnableOption ''
```
