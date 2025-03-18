From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: sync kernel settings with upstream package
Date: Tue, 18 Mar 2025 09:45:49 +0000
Message-ID: <390364.rc2000610241@nixpkgs.nixlore.dev>
In-Reply-To: <390364.patch.f1dd16205503@nixpkgs.nixlore.dev>
References: <390364@nixpkgs.nixlore.dev> <390364.patch.f1dd16205503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390364#discussion_r2000610241
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -103,6 +103,9 @@ let
>  
>            }
>            // lib.optionalAttrs (isLqx) {
> +            # https://github.com/damentz/liquorix-package/commit/07b176edc002f2a7825ae181613e1f79a3650fd2
> +            CMDLINE="audit=0 intel_pstate=disable amd_pstate=disable ";

```suggestion
            CMDLINE = "audit=0 intel_pstate=disable amd_pstate=disable ";
```
