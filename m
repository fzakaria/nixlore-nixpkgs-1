From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: init at 1.9.1
Date: Thu, 09 Jan 2025 00:40:06 +0000
Message-ID: <371658.rc1908037915@nixpkgs.nixlore.dev>
In-Reply-To: <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev> <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658#discussion_r1908037915
X-GitHub-Login: lucasew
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

that will create a sdjfklasjfdalkfjdskla-source into $out, you should remove the mkdir for it to work if you use the ln approach
