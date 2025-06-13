From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahwm: drop
Date: Fri, 13 Jun 2025 03:38:12 +0000
Message-ID: <416319.rc2144143258@nixpkgs.nixlore.dev>
In-Reply-To: <416319@nixpkgs.nixlore.dev>
References: <416319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416319#discussion_r2144143258
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -14,7 +14,7 @@
> 
>  - The `offrss` package was removed due to lack of upstream maintenance since 2012. It's recommended for users to migrate to another RSS reader
> -
> +- The `yeahwm` package and NixOS module were removed due to the package being broken and unmaintained upstream.

This should be moved to `nixos/doc`, and package removal isn't announced generally (I don't know what the other packages here are, but we didn't do this before, this should be spontaneous by some contributors.)
