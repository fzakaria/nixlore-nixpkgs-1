From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pychess: init at 1.0.5
Date: Wed, 23 Oct 2024 08:47:01 +0000
Message-ID: <344387.rc1812226644@nixpkgs.nixlore.dev>
In-Reply-To: <344387.patch.ca88a5ffe24a@nixpkgs.nixlore.dev>
References: <344387@nixpkgs.nixlore.dev> <344387.patch.ca88a5ffe24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344387#discussion_r1812226644
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  pname = "pychess";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "pychess";
> +    repo = "pychess";
> +    rev = "${version}";
> +    sha256 = "sha256-hxc+vYvCeiM0+oOu1peI9qkZg5PeIsDMCiydJQAuzOk=";

```suggestion
    hash = "sha256-hxc+vYvCeiM0+oOu1peI9qkZg5PeIsDMCiydJQAuzOk=";
```
