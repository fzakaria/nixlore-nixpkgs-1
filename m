From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 25 Mar 2025 13:24:43 +0000
Message-ID: <388735.rc2012093426@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006205219@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006205219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2012093426
X-GitHub-Login: emilazy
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

Though I should note that some might object to the patent clause, since it is vague about whether they grant a patent licence for anything use of unmodified version would infringe on, by my reading leaning slightly towards disclaiming against granting that. For instance, Fedora rejects software licensed under CC0 because of its explicit wording around not granting patent rights. Not sure if they consider this one to be meaningfully different or if they just haven’t looked at it since making that decision.
