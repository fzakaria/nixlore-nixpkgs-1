From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 29 Oct 2024 16:31:24 +0000
Message-ID: <344289.rc1821174945@nixpkgs.nixlore.dev>
In-Reply-To: <344289.rc1819472354@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.rc1819472354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1821174945
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "cranelift-bforest-0.108.1" = "sha256-WVRj6J7yXLFOsud9qKugmYja0Pe7AqZ0O2jgkOtHRg8=";
> +    };
> +  };
> +

Oh I didn't see that it was above.
Can you put the whole "check" block (from `# Tests are failing in the sandbox because of some redis integration tests` to `doInstallCheck = true;` just above `passthru` please ?
