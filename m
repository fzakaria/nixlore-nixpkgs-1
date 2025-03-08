From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass-ng: init at 0.0.22
Date: Sat, 08 Mar 2025 07:42:31 +0000
Message-ID: <352574.rc1986018942@nixpkgs.nixlore.dev>
In-Reply-To: <352574.rc1913471206@nixpkgs.nixlore.dev>
References: <352574@nixpkgs.nixlore.dev> <352574.rc1913471206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352574#discussion_r1986018942
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yopass-ng/package.nix b/pkgs/by-name/yo/yopass-ng/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/paepckehh/yopass-ng/releases/tag/v${version}";
> +    homepage = "https://paepcke.de/yopass-ng";
> +    description = "Yopass, selfhosted secret sharing service, as convenient, all-in-one embedded, multilingual, hardened single binary.";

- fixed description
- added gitUpdater hook
- bump version (running checks again...)
