From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sun, 31 Mar 2024 13:34:02 +0000
Message-ID: <291129.rc1545671568@nixpkgs.nixlore.dev>
In-Reply-To: <291129.rc1501559645@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev> <291129.rc1501559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#discussion_r1545671568
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  version = "1.1.2837";
> +
> +  src = fetchFromGitHub {
> +    owner = "nesbox";
> +    repo = "TIC-80";
> +    rev = "v" + version;
> +    sha256 = "sha256-2hSaLWw57F19tSfgJvBgbqW52vCu8p/TmoybYzQEybE=";
> +    fetchSubmodules = true;

Could you add that limitation as a comment?
