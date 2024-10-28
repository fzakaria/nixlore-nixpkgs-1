From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagspaces: init at 5.9.2
Date: Mon, 28 Oct 2024 22:17:11 +0000
Message-ID: <336094.rc1819842052@nixpkgs.nixlore.dev>
In-Reply-To: <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
References: <336094@nixpkgs.nixlore.dev> <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336094#discussion_r1819842052
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tagspaces/package.nix b/pkgs/by-name/ta/tagspaces/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  meta = {
> +    description = "Free, no vendor lock-in, open source application for managing local files with the help of tags";
> +    changelog = "https://github.com/tagspaces/tagspaces/blob/develop/CHANGELOG.md";
> +    homepage = "https://www.tagspaces.org";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ gador ];
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];

I thought .asar files contain minified Javascript? Or do we consider that to be equivalent to "bytecode"?
