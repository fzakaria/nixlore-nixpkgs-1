From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 21 Nov 2024 08:04:38 +0000
Message-ID: <353651.rc1851541013@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828347906@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828347906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1851541013
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +        ];
> +        StateDirectory = "conduwuit";

I do like that idea and would be happy with it, though I can see how that could be complex to implement. But if it can be done, that'd be neat.
