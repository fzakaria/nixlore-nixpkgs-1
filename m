From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelle: init at 1.1.0
Date: Mon, 15 Apr 2024 22:33:22 +0000
Message-ID: <304353.rc1566506398@nixpkgs.nixlore.dev>
In-Reply-To: <304353.patch.6e1ec9985c6e@nixpkgs.nixlore.dev>
References: <304353@nixpkgs.nixlore.dev> <304353.patch.6e1ec9985c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304353#discussion_r1566506398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelle/package.nix b/pkgs/by-name/la/labelle/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "labelle";
> +  version = "1.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "labelle-org";
> +    repo = pname;

```suggestion
    repo = "labelle";
```
