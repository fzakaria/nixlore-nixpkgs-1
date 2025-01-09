From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: init at 1.9.1
Date: Thu, 09 Jan 2025 00:46:11 +0000
Message-ID: <371658.rc1908044330@nixpkgs.nixlore.dev>
In-Reply-To: <371658.rc1908037915@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev> <371658.rc1908037915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658#discussion_r1908044330
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    tag = version;
> +    hash = "sha256-BYCRqb27QWOo74w3O6tfZGEDF3UInsgshsIm9uxOm+8=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    ln -s $src $out

Hm yeah this creates a bunch of chmod errors.
