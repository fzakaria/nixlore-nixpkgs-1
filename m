From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Tue, 15 Oct 2024 13:40:09 +0000
Message-ID: <284453.rc1801192079@nixpkgs.nixlore.dev>
In-Reply-To: <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1801192079
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deshaw";
> +    repo = "pyflyby";
> +    rev = version;
> +    hash = "sha256-QkoFr9tFtZ+ZEWlxe9csrzoYFl9/V2l4hKYfUWsXUdc=";
> +  };
> +  disabled = python3.pythonOlder "3.8";
> +

```suggestion
```
The minimum Python version in nixpkgs is 3.9 so this expression wouldn't do much.
