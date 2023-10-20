From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Fri, 20 Oct 2023 02:17:37 +0000
Message-ID: <261378.rc1366364820@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1365840239@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1365840239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1366364820
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,84 @@
> [...]
> +       };
> +       default = {};
> +       description = "Settings for auto-epp application";
> +     };
> +
> +   };
> +
> +  };

any linter i can use that follows nixpkgs'  requirements ?
