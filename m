From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otadump: init at 0.1.2
Date: Sun, 08 Dec 2024 06:16:45 +0000
Message-ID: <329129.rc1874623674@nixpkgs.nixlore.dev>
In-Reply-To: <329129.patch.9bdb97c052d5@nixpkgs.nixlore.dev>
References: <329129@nixpkgs.nixlore.dev> <329129.patch.9bdb97c052d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329129#discussion_r1874623674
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

missing `mainProgram`
