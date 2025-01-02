From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Thu, 02 Jan 2025 15:38:19 +0000
Message-ID: <368594.rc1900999907@nixpkgs.nixlore.dev>
In-Reply-To: <368594.patch.e1b59f78a99c@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.patch.e1b59f78a99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1900999907
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -437,6 +437,8 @@ in {
>    hedgedoc = handleTest ./hedgedoc.nix {};
>    herbstluftwm = handleTest ./herbstluftwm.nix {};
>    homebox = handleTest ./homebox.nix {};
> +  homer-caddy = handleTest ./homer-caddy.nix {};
> +  homer-nginx = handleTest ./homer-nginx.nix {};

How about creating a own subdirectory for homer and putting both tests under `nixosTests.homer` directly?
E.g. like `nixos/tests/sourcehut`, for example.
