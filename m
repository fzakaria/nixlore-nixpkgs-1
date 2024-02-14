From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 14 Feb 2024 15:53:17 +0000
Message-ID: <286496.rc1489704421@nixpkgs.nixlore.dev>
In-Reply-To: <286496.r1880655686@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.r1880655686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1489704421
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/nf-core/default.nix b/pkgs/applications/science/biology/nf-core/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python package with helper tools for the nf-core community";
> +    homepage = "https://nf-co.re/tools";
> +    changelog = "https://github.com/nf-core/tools/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edmundmiller ];
> +  };

Does it come with a `./bin` executable (being listed in `all-packages.nix`)? If so, you may consider setting `meta.mainProgram`.
