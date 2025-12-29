From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Mon, 29 Dec 2025 22:32:57 +0000
Message-ID: <415364.rc2651881872@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2651881872
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    flaky
> +    jax
> +    optax
> +  ];
> +
> +  meta = {
> +    homepage = "https://pennylane.ai";
> +    description = "Python framework for quantum programming";

Add: `changelog = "https://github.com/PennyLaneAI/pennylane/releases/tag/${src.tag}";
