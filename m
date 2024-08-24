From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hxtools: init at 2023122
Date: Sat, 24 Aug 2024 15:00:13 +0000
Message-ID: <337016.rc1730014393@nixpkgs.nixlore.dev>
In-Reply-To: <337016.patch.348a1278d964@nixpkgs.nixlore.dev>
References: <337016@nixpkgs.nixlore.dev> <337016.patch.348a1278d964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337016#discussion_r1730014393
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  buildInputs = [
> +    libHX
> +  ];
> +
> +  strictDeps = true;
> +
> +  meta = {

is there a reason you didn't add yourself to `maintainers`?
