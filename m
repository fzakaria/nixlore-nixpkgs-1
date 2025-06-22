From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/selinux: init
Date: Sun, 22 Jun 2025 17:16:05 +0000
Message-ID: <396177.rc2160409124@nixpkgs.nixlore.dev>
In-Reply-To: <396177.rc2160408725@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev> <396177.rc2160408725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177#discussion_r2160409124
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
> @@ -0,0 +1,119 @@
> [...]
> +          extraStructuredConfig = with lib.kernel; {
> +            SECURITY_SELINUX = yes;
> +            SECURITY_SELINUX_BOOTPARAM = yes;
> +          };
> +          patch = null;
> +        }
> +      ];
> +      kernelParams = [ "security=selinux" ];

Yes, I'm aware of that option since I'm the one who made it. I haven't had time to continue this.
