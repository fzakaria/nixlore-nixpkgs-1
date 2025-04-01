From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: init at 0.8.0
Date: Tue, 01 Apr 2025 21:18:56 +0000
Message-ID: <395071.rc2023692188@nixpkgs.nixlore.dev>
In-Reply-To: <395071.rc2023687494@nixpkgs.nixlore.dev>
References: <395071@nixpkgs.nixlore.dev> <395071.rc2023687494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395071#discussion_r2023692188
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bgpkit";
> +    repo = "monocle";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vpGCYU/vW4cQFuAWxa+ZkuKLB4NSs5tPW2iWVE8iPAk=";
> +  };
> +

i don't think versionCheckHook was ever a requirement but ok
