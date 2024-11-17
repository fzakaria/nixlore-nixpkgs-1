From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 17 Nov 2024 11:04:22 +0000
Message-ID: <353651.rc1845410106@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828359930@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828359930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1845410106
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +          "AF_INET6"
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"

Done
