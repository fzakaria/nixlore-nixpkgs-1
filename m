From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bpemb: init at 0.3.5
Date: Mon, 18 Mar 2024 16:32:03 +0000
Message-ID: <295263.rc1528886552@nixpkgs.nixlore.dev>
In-Reply-To: <295263.rc1528790622@nixpkgs.nixlore.dev>
References: <295263@nixpkgs.nixlore.dev> <295263.rc1528790622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295263#discussion_r1528886552
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpemb/default.nix b/pkgs/development/python-modules/bpemb/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    numpy
> +    requests
> +    sentencepiece
> +    tqdm
> +  ];
> +
> +  # pypi builds no tests...
> +  doCheck = false;

Sure.
Thanks for opening the issue.
