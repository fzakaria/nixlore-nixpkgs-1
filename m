From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexminted: init at 0.1.0b2
Date: Tue, 28 May 2024 13:48:46 +0000
Message-ID: <315336.rc1617281925@nixpkgs.nixlore.dev>
In-Reply-To: <315336.patch.894459e68fe5@nixpkgs.nixlore.dev>
References: <315336@nixpkgs.nixlore.dev> <315336.patch.894459e68fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315336#discussion_r1617281925
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexminted/package.nix b/pkgs/by-name/la/latexminted/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-O+p08Yg7seL3Nn4B+osV5EizLDfDTCh+YILRYgENPs4=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```

According to recent studies...
