From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/auto-cpufreq: init vm test
Date: Mon, 28 Oct 2024 22:37:11 +0000
Message-ID: <350507.rc1819858379@nixpkgs.nixlore.dev>
In-Reply-To: <350507.rc1819723906@nixpkgs.nixlore.dev>
References: <350507@nixpkgs.nixlore.dev> <350507.rc1819723906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350507#discussion_r1819858379
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/auto-cpufreq.nix b/nixos/tests/auto-cpufreq.nix
> @@ -0,0 +1,33 @@
> [...]
> +    nodes = {
> +      machine =
> +        { pkgs, ... }:
> +        {
> +          # service will still start but since vm inside qemu cpufreq adjustments
> +          # cannot be made. This will resource in the following error but the service
> +          # remains up:
> +          #   ERROR:

I agree but theres no way Im aware of to supress the error inside of qemu
