From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.locust: init at 2.31.2
Date: Thu, 15 Aug 2024 06:02:16 +0000
Message-ID: <334644.rc1718001394@nixpkgs.nixlore.dev>
In-Reply-To: <334644.patch.be67987bf614@nixpkgs.nixlore.dev>
References: <334644@nixpkgs.nixlore.dev> <334644.patch.be67987bf614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334644#discussion_r1718001394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +  tomli,
> +  werkzeug,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "locust";
> +  version = "2.31.2";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
