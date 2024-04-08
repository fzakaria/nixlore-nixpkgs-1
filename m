From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Mon, 08 Apr 2024 22:19:05 +0000
Message-ID: <302681.rc1556485327@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.516aef285773@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.516aef285773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1556485327
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
> @@ -1,46 +1,49 @@
> [...]
>              };
> +          };
>          };
> -    };
> +      };
> +  };
>  
>    # client# [    4.542997] mount[777]: sh: systemd-ask-password: command not found

Maybe we can remove this line now
