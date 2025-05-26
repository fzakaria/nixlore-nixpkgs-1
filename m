From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Mon, 26 May 2025 11:42:06 +0000
Message-ID: <410569.rc2107150701@nixpkgs.nixlore.dev>
In-Reply-To: <410569.patch.f34483be5ee2@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev> <410569.patch.f34483be5ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#discussion_r2107150701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -760,60 +760,60 @@ in
> [...]
> -  mealie = handleTest ./mealie.nix { };
> -  mediamtx = handleTest ./mediamtx.nix { };
>    mediatomb = handleTest ./mediatomb.nix { };
>    mediawiki = handleTest ./mediawiki.nix { };
> -  meilisearch = handleTest ./meilisearch.nix { };
> +  mealie = runTest ./mealie.nix;
> +  mediamtx = runTest ./mediamtx.nix;
> +  meilisearch = runTest ./meilisearch.nix;

Not alphabetical. More occur in the rest of the file.
