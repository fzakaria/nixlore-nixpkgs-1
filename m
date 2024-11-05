From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-v5: init at 0.8.2
Date: Tue, 05 Nov 2024 23:18:39 +0000
Message-ID: <353564.rc1830200021@nixpkgs.nixlore.dev>
In-Reply-To: <353564.rc1829528000@nixpkgs.nixlore.dev>
References: <353564@nixpkgs.nixlore.dev> <353564.rc1829528000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353564#discussion_r1830200021
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "cargo-v5";
> +  version = "0.8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "vexide";
> +    repo = "cargo-v5";
> +    rev = "9d5f6e014c80838ff2b0cca401bcbd518c1e9274";

The repository does not (as of writing) have version tags.
