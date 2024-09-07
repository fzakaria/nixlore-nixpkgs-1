From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.haralyzer: init at 2.4.1
Date: Sat, 07 Sep 2024 18:20:21 +0000
Message-ID: <340315.rc1748897999@nixpkgs.nixlore.dev>
In-Reply-To: <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
References: <340315@nixpkgs.nixlore.dev> <340315.patch.99e301e0d41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340315#discussion_r1748897999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/haralyzer/default.nix b/pkgs/development/python-modules/haralyzer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-4Q0kNorZwE1zvh768sLRgIP4vRvI1Ide3uSfzqL5oIU=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  dependencies = with python3Packages; [

```suggestion
  dependencies = [
```
