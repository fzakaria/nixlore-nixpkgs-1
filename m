From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Fri, 21 Mar 2025 11:09:36 +0000
Message-ID: <388735.rc2007354692@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006125878@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006125878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2007354692
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dependencies = [
> +    accelerate
> +    datasets
> +    rich
> +    transformers
> +  ];
> +
> +  doCheck = true;

Enabling the tests requires to download models from https://huggingface.co.
