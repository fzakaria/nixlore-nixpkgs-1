From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otadump: init at 0.1.2
Date: Sun, 08 Dec 2024 16:38:02 +0000
Message-ID: <329129.rc1874949240@nixpkgs.nixlore.dev>
In-Reply-To: <329129.rc1874623674@nixpkgs.nixlore.dev>
References: <329129@nixpkgs.nixlore.dev> <329129.rc1874623674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329129#discussion_r1874949240
X-GitHub-Login: axelkar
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

Hi, why is mainProgram needed when the pname is the same as the program's name? Is this a new policy in Nixpkgs?
