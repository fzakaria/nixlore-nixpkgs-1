From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bevy_cli: init at v0.1.0
Date: Sun, 09 Feb 2025 05:41:50 +0000
Message-ID: <380472.rc1948013658@nixpkgs.nixlore.dev>
In-Reply-To: <380472.rc1947996432@nixpkgs.nixlore.dev>
References: <380472@nixpkgs.nixlore.dev> <380472.rc1947996432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380472#discussion_r1948013658
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_cli/package.nix b/pkgs/by-name/be/bevy_cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +
> +  pkg-config,
> +  openssl,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_cli";
> +  version = "v0.1.0";

Thanks for catching that. It has been a while 😅 Sorry this was avoidable 🙈
