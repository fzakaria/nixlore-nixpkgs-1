From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Fri, 09 Aug 2024 05:16:55 +0000
Message-ID: <332183.rc1710760591@nixpkgs.nixlore.dev>
In-Reply-To: <332183.rc1709004216@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.rc1709004216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1710760591
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -340,6 +344,29 @@ in
> [...]
>      };
>  
> +    containerdConfigTemplate = mkOption {
> +      type = with types; str;
> +      default = ''
> +        # Base K3s config
> +        {{ template "base" . }}
> +      '';

Done
