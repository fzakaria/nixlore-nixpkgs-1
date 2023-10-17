From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Tue, 17 Oct 2023 07:44:46 +0000
Message-ID: <261166.rc1361657317@nixpkgs.nixlore.dev>
In-Reply-To: <261166.rc1360985054@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.rc1360985054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1361657317
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {
> +    description = "Standalone official anki sync server";
> +    homepage = "https://apps.ankiweb.net";
> +    license = with licenses; [ agpl3Plus ];
> +    maintainers = with maintainers; [ martinetd ];
> +  };

I'm pretty sure they are set by default in `buildRustPackage`:

https://github.com/NixOS/nixpkgs/blob/369fdb3be8dfd6ce45a61152d161b2c9c0c8a873/pkgs/build-support/rust/build-rust-package/default.nix#L159-L170
