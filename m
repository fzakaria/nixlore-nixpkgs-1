From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 11 Mar 2025 10:38:38 +0000
Message-ID: <388735.rc1988936197@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc1988496143@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc1988496143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r1988936197
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    datasets
> +    huggingface_hub
> +    pandas
> +    fire
> +    tqdm
> +  ];
> +
> +  doCheck = false;

Looks like it could be enabled, fixed.
