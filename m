From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghstack: init at 0.9.3
Date: Sun, 15 Sep 2024 20:00:30 +0000
Message-ID: <341572.rc1760311270@nixpkgs.nixlore.dev>
In-Reply-To: <341572.patch.879738c42d49@nixpkgs.nixlore.dev>
References: <341572@nixpkgs.nixlore.dev> <341572.patch.879738c42d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341572#discussion_r1760311270
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "ghstack";
> +  version = "v0.9.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ezyang";
> +    repo = "ghstack";
> +    rev = "0c412bf";

```suggestion
    rev = "0c412bf0d9515e11b58cddaeb1b1d9f0b17a5295"; # no tags
```
