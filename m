From: "ret2pop" <ret2pop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-cloudflare: init at 0.0.9
Date: Sun, 23 Feb 2025 11:14:32 +0000
Message-ID: <383034.rc1966744694@nixpkgs.nixlore.dev>
In-Reply-To: <383034.rc1966719947@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev> <383034.rc1966719947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034#discussion_r1966744694
X-GitHub-Login: ret2pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "octodns-cloudflare";
> +  version = "0.0.9";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

I squashed the commits and both commit messages are listed in the single squashed commit, so actually there is both the maintainers commit and the package commit squashed into one commit. Also, I now have updated the python version.
