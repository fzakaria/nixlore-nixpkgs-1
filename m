From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Thu, 03 Jul 2025 07:46:27 +0000
Message-ID: <421992.rc2182100456@nixpkgs.nixlore.dev>
In-Reply-To: <421992.patch.e791617cc529@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev> <421992.patch.e791617cc529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#discussion_r2182100456
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -4,29 +4,23 @@
> [...]
>    fetchNpmDeps,
>    writeShellApplication,
> -  cacert,
> -  curl,
> -  gnused,
> -  jq,
> -  nix-prefetch-github,
> -  prefetch-npm-deps,

Imho this edit deserves its own commit (order doesn't matter)
