From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k5prog: init at unstable-2023-12-29
Date: Tue, 29 Oct 2024 12:30:41 +0000
Message-ID: <288751.rc1820705719@nixpkgs.nixlore.dev>
In-Reply-To: <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
References: <288751@nixpkgs.nixlore.dev> <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288751#discussion_r1820705719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k5/k5prog/package.nix b/pkgs/by-name/k5/k5prog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp k5prog $out/bin/
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater {
> +    url = "https://github.com/sq5bpf/k5prog.git";

Is this not picked up automatically?
