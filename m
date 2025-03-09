From: "atar13" <atar13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Sun, 09 Mar 2025 15:45:08 +0000
Message-ID: <388332.rc1986354097@nixpkgs.nixlore.dev>
In-Reply-To: <388332.rc1986290017@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.rc1986290017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1986354097
X-GitHub-Login: atar13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "soundalike";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "derat";
> +    repo = "soundalike";
> +    rev = "v0.1.2";

Updated here: https://github.com/NixOS/nixpkgs/pull/388332/commits/42e71648fbdeae7a11ae676f79368b53bc7109f0#diff-47af9a8742ec5a33fdbd0014e8cbb054f0e3c03333bb16da840c1d4803f63f77L17-R17
