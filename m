From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerogramme: init at 0.3.0
Date: Tue, 06 Aug 2024 14:03:31 +0000
Message-ID: <332674.rc1705601888@nixpkgs.nixlore.dev>
In-Reply-To: <332674.rc1705568614@nixpkgs.nixlore.dev>
References: <332674@nixpkgs.nixlore.dev> <332674.rc1705568614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332674#discussion_r1705601888
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "imap-codec-2.0.0" = "sha256-o64Q74Q84xLRfU4K4JtcjyS0J8mfoApvUs9siscd0RA=";
> +      "imap-flow-0.1.0" = "sha256-IopxybuVt5OW6vFiw/4MxojzaNZrKu2xyfaX6F8IYlA=";
> +      "k2v-client-0.0.4" = "sha256-V71FCIsgK3VStFOzVntm8P0vXRobF5rQ74qar+cKyik=";
> +      "smtp-message-0.1.0" = "sha256-FoSakm3D1xg1vefLf/zkyvzsij1G0QstK3CRo+LbByE=";
> +    };
> +  };

I did initially try with cargoHash, but got an error referring to the git dependencies and so to use cargoLock.lockFile instead as they are not currently supported.

If there is another way around this then more than happy to implement it, or can add a comment for clarification.
