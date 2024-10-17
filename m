From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Thu, 17 Oct 2024 06:41:01 +0000
Message-ID: <284453.rc1804196172@nixpkgs.nixlore.dev>
In-Reply-To: <284453.rc1801192079@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.rc1801192079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1804196172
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

Sorry if I was unclear; I wasn't asking you to not follow upstream's restriction, I simply pointed out that in nixpkgs that restriction is implied in this case (and is even stricter).
