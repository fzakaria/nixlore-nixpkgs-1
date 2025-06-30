From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 30 Jun 2025 20:54:12 +0000
Message-ID: <417048.rc2175918685@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2154302894@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2154302894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2175918685
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix b/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix
> @@ -0,0 +1,41 @@
> [...]
> +  name,
> +  url,
> +  hash,
> +  npmDepsHash,
> +  patches ? [ ],
> +}:
> +
> +{

you're right, it works fine as one function :+1:
