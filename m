From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.aiotarfile: init at 0.5.1
Date: Sat, 14 Sep 2024 17:22:11 +0000
Message-ID: <332301.rc1759770085@nixpkgs.nixlore.dev>
In-Reply-To: <332301.rc1706582353@nixpkgs.nixlore.dev>
References: <332301@nixpkgs.nixlore.dev> <332301.rc1706582353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332301#discussion_r1759770085
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rhelmot";
> +    repo = "aiotarfile";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DslG+XxIYb04I3B7m0fmRmE3hFCczF039QhSVdHGPL8=";
> +  };
> +  # TODO(nicoo): extend updateScript to update Cargo.lock & cargoDeps.outputHashes
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

Thanks, I'll update that then.

Sorry for the slow reply, I was rather unwell the past couple months.  :/
