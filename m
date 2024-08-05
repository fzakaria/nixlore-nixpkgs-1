From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Mon, 05 Aug 2024 14:51:58 +0000
Message-ID: <296424.rc1704244022@nixpkgs.nixlore.dev>
In-Reply-To: <296424.rc1704230916@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.rc1704230916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1704244022
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    };
> +  };
> +
> +  buildInputs = [
> +    file
> +    sqlite
> +    zstd
> +  ];

I did remove this. I'll add this back.
