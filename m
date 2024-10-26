From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 26 Oct 2024 13:24:55 +0000
Message-ID: <348588.rc1817851304@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1817704093@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1817704093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1817851304
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,125 @@
> [...]
> +      description = "Swapspace, a dynamic swap space manager";
> +      serviceConfig = {
> +        ExecStart = [
> +          ""
> +          "${lib.getExe cfg.package} -c ${configFile} ${utils.escapeSystemdExecArgs cfg.extraArgs}"
> +        ];
> +      };
> +    };

pushed a fixup! commit for review, will rebase if approved
