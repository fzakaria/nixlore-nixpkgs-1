From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Thu, 13 Jun 2024 02:03:51 +0000
Message-ID: <316901.rc1637382625@nixpkgs.nixlore.dev>
In-Reply-To: <316901.patch.306018c0405d@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.patch.306018c0405d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1637382625
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "autotools-language-server";
> +  version = "0.0.19";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Freed-Wu";
> +    repo = "autotools-language-server";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
Help to avoid confusion.
