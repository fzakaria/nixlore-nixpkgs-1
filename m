From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.specfile: init at 0.32.6
Date: Mon, 09 Dec 2024 12:38:00 +0000
Message-ID: <358631.rc1875916139@nixpkgs.nixlore.dev>
In-Reply-To: <358631.patch.0995fa0c6b2a@nixpkgs.nixlore.dev>
References: <358631@nixpkgs.nixlore.dev> <358631.patch.0995fa0c6b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358631#discussion_r1875916139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/specfile/default.nix b/pkgs/development/python-modules/specfile/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "specfile";
> +  version = "0.32.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "packit";
> +    repo = "specfile";
> +    rev = version;

```suggestion
    tag = version;
```
