From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywikibot: init at 9.5.0
Date: Wed, 23 Oct 2024 20:13:07 +0000
Message-ID: <333068.rc1813469960@nixpkgs.nixlore.dev>
In-Reply-To: <333068.patch.6bb49a52f3d6@nixpkgs.nixlore.dev>
References: <333068@nixpkgs.nixlore.dev> <333068.patch.6bb49a52f3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333068#discussion_r1813469960
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywikibot/default.nix b/pkgs/development/python-modules/pywikibot/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  requests,
> +  packaging,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pywikibot";
> +  version = "9.3.1";

```suggestion
  version = "9.4.1";
```
