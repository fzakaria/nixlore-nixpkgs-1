From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.local-attention: init at 1.9.15
Date: Thu, 12 Dec 2024 13:34:44 +0000
Message-ID: <359494.rc1882107299@nixpkgs.nixlore.dev>
In-Reply-To: <359494.patch.f6def22d89df@nixpkgs.nixlore.dev>
References: <359494@nixpkgs.nixlore.dev> <359494.patch.f6def22d89df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359494#discussion_r1882107299
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/local-attention/default.nix b/pkgs/development/python-modules/local-attention/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "local-attention";
> +  version = "1.9.15";
> +  format = "wheel";
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/86/88/1a952205a1f40c38ff3c956d245ff4f0579208ba5859c05124b2d937dcc5/local_attention-1.9.15-py3-none-any.whl";
> +    sha256 = "sha256-0wVb24fBqKaMZ5W4SbRT6pwq2w3EJtcvcb1T+Evm4Ns=";
> +  };

```suggestion
  src = fetchPypi {
    inherit pname version;
    hash = "";
  };
```
