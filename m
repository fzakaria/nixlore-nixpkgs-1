From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sst: init at 0.0.246
Date: Tue, 09 Apr 2024 10:21:08 +0000
Message-ID: <300478.rc1557392116@nixpkgs.nixlore.dev>
In-Reply-To: <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev> <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478#discussion_r1557392116
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sst/package.nix b/pkgs/by-name/ss/sst/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-tCAi2v/W5UF+YIkOkzTkIFsmhsI0KR0MNaumHBZ6TaE=";
> +  };
> +
> +  vendorHash = "sha256-F/6VawWgBjpNcjRT2rbf/01Dc5Xzd6KrUD3kFPVUVCQ=";
> +
> +  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
> +
> +  CGO_ENABLED = 0;

Any reason for this?
