From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stream: init at 0.2.0
Date: Mon, 30 Jun 2025 10:11:25 +0000
Message-ID: <405556.rc2174720805@nixpkgs.nixlore.dev>
In-Reply-To: <405556.patch.6bfa191ec321@nixpkgs.nixlore.dev>
References: <405556@nixpkgs.nixlore.dev> <405556.patch.6bfa191ec321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405556#discussion_r2174720805
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -208,4 +208,136 @@ in
>        '';
>      }
>    );
> +
> +  stream = makeTest (

Maybe we should use `runTest`? (see https://github.com/NixOS/nixpkgs/issues/386873).
