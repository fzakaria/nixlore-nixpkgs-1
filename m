From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Fri, 28 Mar 2025 10:40:15 +0000
Message-ID: <388735.rc2018370415@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006205219@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006205219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2018370415
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pythonImportsCheck = [
> +    "cut_cross_entropy"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Memory-efficient cross-entropy loss implementation using Cut Cross-Entropy (CCE)";
> +    homepage = "https://github.com/apple/ml-cross-entropy";
> +    license = lib.licenses.asl20;

License was merged, license value updated, this conversation is resolved 🎉.

Thanks for your help.
