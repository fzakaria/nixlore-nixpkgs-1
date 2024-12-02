From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] philipstv: init at 2.1.1
Date: Mon, 02 Dec 2024 02:53:08 +0000
Message-ID: <359886.rc1865157832@nixpkgs.nixlore.dev>
In-Reply-To: <359886.patch.93dcf8df4c2c@nixpkgs.nixlore.dev>
References: <359886@nixpkgs.nixlore.dev> <359886.patch.93dcf8df4c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359886#discussion_r1865157832
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/philipstv/default.nix b/pkgs/development/python-modules/philipstv/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "bcyran";
> +    repo = "philipstv";
> +    rev = "refs/tags${version}";

```suggestion
    rev = "refs/tags/${version}";
```
