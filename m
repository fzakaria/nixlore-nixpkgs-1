From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 01:32:41 +0000
Message-ID: <417435.rc2170476239@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2170476239
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/default.nix b/nixos/modules/services/home-automation/openthread-border-router/default.nix
> @@ -0,0 +1,313 @@
> [...]
> +            lib.optional sub2_4GHzPhy "OpenThread Border Router has been configured with a channel mask which
> +       includes a sub-2.4GHz IEEE 802.15.4 channel. While there appears to be
> +       support for this in OpenThread, it is not in the Thread standard itself,
> +       as of Thread 1.4.";
> +
> +        assertions =
> +          let
> +            pow = lib.fix (

Add https://github.com/NixOS/nix/issues/10387 as a comment.
