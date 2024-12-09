From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otadump: init at 0.1.2
Date: Mon, 09 Dec 2024 02:45:39 +0000
Message-ID: <329129.rc1875200441@nixpkgs.nixlore.dev>
In-Reply-To: <329129.rc1874623674@nixpkgs.nixlore.dev>
References: <329129@nixpkgs.nixlore.dev> <329129.rc1874623674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329129#discussion_r1875200441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otadump/package.nix b/pkgs/by-name/ot/otadump/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-lTzEgy9mevkmefvTZT9hEBHN5I+kXVqTev5+sy/JoaE=";
> +
> +  meta = {
> +    description = "Command-line tool to extract partitions from Android OTA files";
> +    homepage = "https://github.com/crazystylus/otadump";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.axka ];

Yes, now all packages must have `mainProgram` set, if there is a main executable. See https://github.com/NixOS/nixpkgs/issues/281276 https://github.com/NixOS/nixpkgs/issues/219567
