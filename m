From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghstack: init at 0.9.3
Date: Fri, 13 Sep 2024 20:26:51 +0000
Message-ID: <341572.rc1759458914@nixpkgs.nixlore.dev>
In-Reply-To: <341572.patch.879738c42d49@nixpkgs.nixlore.dev>
References: <341572@nixpkgs.nixlore.dev> <341572.patch.879738c42d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341572#discussion_r1759458914
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "ghstack";
> +    rev = "0c412bf";
> +    hash = "sha256-VDsYIeFL8U5anUJ9KtWhEUeuoaO2qu5K7lSnGTjxNGs=";
> +  };
> +
> +  nativeBuildInputs = [ python3.pkgs.poetry-core ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  build-system = [ python3.pkgs.poetry-core ];

  dependencies = with python3.pkgs; [
```
