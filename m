From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-slice: init at 1.4.2
Date: Fri, 25 Apr 2025 12:20:15 +0000
Message-ID: <399375.rc2060139949@nixpkgs.nixlore.dev>
In-Reply-To: <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev> <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375#discussion_r2060139949
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-slice/package.nix b/pkgs/by-name/ku/kubectl-slice/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildGo124Module rec {
> +  pname = "kubectl-slice";
> +  version = "1.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "patrickdappollonio";
> +    repo = pname;

Use of pname like this is an anti pattern and discouraged.
