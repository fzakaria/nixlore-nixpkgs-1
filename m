From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Sun, 28 Jan 2024 07:52:57 +0000
Message-ID: <284453.rc1468779137@nixpkgs.nixlore.dev>
In-Reply-To: <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1468779137
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "deshaw";
> +    repo = "pyflyby";
> +    rev = version;
> +    hash = "sha256-4zDgxq1mSyixnmkSeUXbJMMdg5qhDwZUvcxoOB4jeEI=";
> +  };
> +

```suggestion

  disabled = python3.pythonOlder "3.7";

```
