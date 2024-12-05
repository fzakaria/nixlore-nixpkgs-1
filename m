From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:35:02 +0000
Message-ID: <353651.rc1871716240@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871646601@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871646601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871716240
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +          "@privileged"
> +          "@keyring"
> +          "@ipc"
> +        ];
> +        SystemCallErrorNumber = "EPERM";
> +
> +        StateDirectory = "conduwuit";
> +        StateDirectoryMode = "0700";

What static data would you serve? conduwuit doesn't contain static data to serve.
