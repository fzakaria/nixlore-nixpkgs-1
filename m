From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Tue, 24 Sep 2024 20:30:44 +0000
Message-ID: <344298.rc1774041977@nixpkgs.nixlore.dev>
In-Reply-To: <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev> <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#discussion_r1774041977
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaphammer/package.nix b/pkgs/by-name/ea/eaphammer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  pname = "eaphammer";
> +  version = "1.14.1";
> +  pyproject = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "s0lst1c3";
> +    repo = "eaphammer";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
