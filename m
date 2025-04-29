From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 06:26:51 +0000
Message-ID: <388735.rc2065584642@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2063129057@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2063129057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065584642
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # Many tests require internet access.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "trl" ];
> +
> +  meta = {
> +    description = "Train transformer language models with reinforcement learning";
> +    homepage = "https://github.com/huggingface/trl";

Thanks, good suggestion!
