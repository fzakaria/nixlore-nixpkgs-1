From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bpemb: init at 0.3.5
Date: Mon, 18 Mar 2024 16:03:36 +0000
Message-ID: <295263.rc1528844206@nixpkgs.nixlore.dev>
In-Reply-To: <295263.rc1528790622@nixpkgs.nixlore.dev>
References: <295263@nixpkgs.nixlore.dev> <295263.rc1528790622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295263#discussion_r1528844206
X-GitHub-Login: ViZiD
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

> Can we fetch the source from GitHub? It would be a good idea to suggest to upstream to add git tag if necessary.

All right. Can I use commit hash in rev for now?
