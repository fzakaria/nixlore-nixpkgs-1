From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmath: init at 1.10.15
Date: Mon, 21 Jul 2025 13:53:14 +0000
Message-ID: <417018.rc2219285159@nixpkgs.nixlore.dev>
In-Reply-To: <417018.rc2219228472@nixpkgs.nixlore.dev>
References: <417018@nixpkgs.nixlore.dev> <417018.rc2219228472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417018#discussion_r2219285159
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  meta = {
> +    description = "Simple notebook app with LaTeX capabilities";
> +    homepage = "https://lehtodigital.fi/lmath/";
> +    mainProgram = "lmath";
> +
> +    license = {
> +      fullName = "L'Math software license";
> +      url = "https://lehtodigital.fi/lmath/license/";

The site appears to have had an update to the layout, and it apparently removed that url. There doesn't appear to be a link to just the license, but it does pop up on the [download page](https://lehtodigital.fi/lmath/downloads/home/?lang=en) before it has been accepted. Not sure what to do here 🤔
