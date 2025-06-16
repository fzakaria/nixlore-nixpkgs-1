From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: init at 0.25.2
Date: Mon, 16 Jun 2025 10:23:23 +0000
Message-ID: <417031.rc2149600348@nixpkgs.nixlore.dev>
In-Reply-To: <417031.rc2148995442@nixpkgs.nixlore.dev>
References: <417031@nixpkgs.nixlore.dev> <417031.rc2148995442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417031#discussion_r2149600348
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    sox
> +  ];
> +
> +  sampleContent = fetchzip {
> +    url = "https://archive.org/download/tennyson-discography_/Tennyson%20-%20With%20You%20-%20Lay-by.zip";
> +    hash = "sha256-/MgnOgn+OSPPg9wkJ32hq+1MXDdW+Qo9MqLtZMLQYBY=";
> +    stripRoot = false;
> +  };

Good idea 👍.
