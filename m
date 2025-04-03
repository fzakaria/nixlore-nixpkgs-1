From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/config/sysctl: set options from nested set, as they become available
Date: Thu, 03 Apr 2025 19:53:12 +0000
Message-ID: <392127.rc2027644926@nixpkgs.nixlore.dev>
In-Reply-To: <392127.rc2027520405@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev> <392127.rc2027520405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127#discussion_r2027644926
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -1,85 +1,634 @@
> [...]
> +    };
>    };
> 
>    config = {
> +    systemd = {
> +      paths =
> +        {
> +          "nixos-sysctl@" = {

@r-vdp @SuperSandro2000 Since you commented on #391329 and the issue of setting options only available later, I am be interested in your opinions on this. What would be your preferred approach?
