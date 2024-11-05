From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 05 Nov 2024 15:27:55 +0000
Message-ID: <353386.rc1829557958@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1829557958
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  python3,
> +}:
> +let
> +  py-pkgs = python.pkgs;
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      # Current nixpkgs version is too outdated, posting maintainer
> +      # explicitly warns against relaxing this dependency

Why is 0.82.0 tagged in October 3th too outdated? What is preventing you from updating it?
