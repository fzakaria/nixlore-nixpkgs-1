From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 15:43:43 +0000
Message-ID: <263462.rc1373383223@nixpkgs.nixlore.dev>
In-Reply-To: <263462.rc1373378206@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.rc1373378206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1373383223
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/non-switchable-system.nix b/nixos/tests/non-switchable-system.nix
> @@ -0,0 +1,15 @@
> [...]
> +  nodes.machine = {
> +    system.switch.enable = false;
> +  };
> +
> +  testScript = ''
> +    machine.fail("test -e /run/current-system/bin/switch-to-configuration")
> +  '';
> +}

Not quite there yet, but I have some more work in the pipeline ;)
