From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Tue, 15 Oct 2024 05:31:29 +0000
Message-ID: <348588.rc1800480248@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800378362@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800378362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1800480248
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,103 @@
> [...]
> +          };
> +          cooldown = mkOption {
> +            type = types.ints.unsigned;
> +            default = 600;
> +            description = ''
> +              Duration (roughly in seconds) of the moratorium on swap allocation that is instated if disk space runs out, or the cooldown time after a new swapfile is successfully allocated before swapspace will consider deallocating swap space again.
> +              The default cooldown period is about 10 minutes.
> +            '';

done
