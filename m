From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: init at 0.30.0
Date: Sat, 20 Apr 2024 11:26:52 +0000
Message-ID: <305525.rc1573253652@nixpkgs.nixlore.dev>
In-Reply-To: <305525.patch.5aac05258dd0@nixpkgs.nixlore.dev>
References: <305525@nixpkgs.nixlore.dev> <305525.patch.5aac05258dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305525#discussion_r1573253652
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lc0/package.nix b/pkgs/by-name/lc/lc0/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "lc0";
> +  version = "0.30.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "LeelaChessZero";
> +    repo = "lc0";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-Q85hXNSexHhk6W48tgJLk0Sf32xBipfg2P2SH1FF89Q=";

```suggestion
    hash = "sha256-Q85hXNSexHhk6W48tgJLk0Sf32xBipfg2P2SH1FF89Q=";
```
