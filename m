From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-typify: init at 0.0.14
Date: Sun, 10 Dec 2023 12:58:29 +0000
Message-ID: <273252.rc1421746041@nixpkgs.nixlore.dev>
In-Reply-To: <273252.patch.2562649f2b5d@nixpkgs.nixlore.dev>
References: <273252@nixpkgs.nixlore.dev> <273252.patch.2562649f2b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273252#discussion_r1421746041
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "oxidecomputer";
> +    repo = "typify";
> +    rev = "v${version}";
> +    sha256 = "sha256-Clwm5hRjPPPRB6xpO8YOGpqnyNFtsSMkPbWBY3etPCI=";
> +  };
> +
> +  cargoSha256 = "sha256-balx5xOtrWwMOFeGQkYQ2f+lcGMCJvdPqE8rH9adkfU=";

```suggestion
  cargoHash = "sha256-balx5xOtrWwMOFeGQkYQ2f+lcGMCJvdPqE8rH9adkfU=";
```
