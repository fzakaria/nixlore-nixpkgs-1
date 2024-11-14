From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitter, fitter: init at 1.8.0
Date: Thu, 14 Nov 2024 09:58:36 +0000
Message-ID: <355869.rc1841909108@nixpkgs.nixlore.dev>
In-Reply-To: <355869.patch.9715a1235a9d@nixpkgs.nixlore.dev>
References: <355869@nixpkgs.nixlore.dev> <355869.patch.9715a1235a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355869#discussion_r1841909108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitter/default.nix b/pkgs/development/python-modules/fitter/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "fitter";
> +  version = "1.7.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "cokelaer";
> +    repo = "fitter";
> +    rev = "v${version}";

Helps to avoid branch/tag confusion.

```suggestion
    rev = "refs/tags/v${version}";
```
