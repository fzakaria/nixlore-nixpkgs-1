From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:04:30 +0000
Message-ID: <276662.rc1749093163@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.1813aaf111ab@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.1813aaf111ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749093163
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pname = "blivet";
> +  version = "3.10.1";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "storaged-project";
> +    repo = pname;
> +    rev = "${pname}-${version}";

```suggestion
    repo = "blivet";
    rev = "blivet-${version}";
```
