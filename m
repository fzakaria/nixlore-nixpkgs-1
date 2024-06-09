From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2.1
Date: Sun, 09 Jun 2024 23:41:19 +0000
Message-ID: <302861.rc1632430526@nixpkgs.nixlore.dev>
In-Reply-To: <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
References: <302861@nixpkgs.nixlore.dev> <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302861#discussion_r1632430526
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "A program for transforming PDF files";
> +    longDescription = ''
> +      PaperJam is a program for transforming PDF files. It can re-arrange
> +      pages, scale and rotate them, put multiple pages on a single sheet, draw
> +      cropmarks, and many other tricks.
> +    '';
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ cbley ];

add mainProgram
