From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Mon, 15 Jan 2024 01:36:23 +0000
Message-ID: <276050.rc1451852898@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451648678@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451648678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451852898
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
> @@ -0,0 +1,340 @@
> [...]
> +    process = subprocess.Popen(
> +        [
> +            "nix",
> +            "build",
> +            "--impure",
> +            "--print-out-paths",
> +            "--no-link",
> +            "--experimental-features", "nix-command flakes",

True!
Change it to nix-build in both functions
