From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Wed, 01 Nov 2023 14:19:04 +0000
Message-ID: <264241.rc1378863235@nixpkgs.nixlore.dev>
In-Reply-To: <264241.rc1378839086@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev> <264241.rc1378839086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#discussion_r1378863235
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "sharkdp";
> +    repo = "numbat";
> +    rev = "v${version}";
> +    hash = "sha256-r6uPe2NL+6r/fKjf0C/5DLdB5YP3SIo8g8EsDxKP/3g=";
> +  };
> +
> +  cargoHash = "sha256-MPqJjCfIwgK8QigWQYfWAYlg9RNMzF4x+0SprS0raKY=";
> +

Why is  `darwin.apple_sdk.frameworks.Security` needed? Or why do I only need the `Security` part of the`apple_sdk`?

Any documentation where I can read about it?
