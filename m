From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Fri, 13 Dec 2024 02:39:15 +0000
Message-ID: <363469.rc1883167396@nixpkgs.nixlore.dev>
In-Reply-To: <363469.rc1881406020@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.rc1881406020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1883167396
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,94 @@
> [...]
> -  buildInputs = [ gtk4 libadwaita ];
> -
> -  runtimeDeps = [
> +  buildInputs = [
> +    libnick
> +    boost
> +    curl
> +    libsecret

This should work, yes
