From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rfeed, python312Packages.rfeed: init at 1.1.1
Date: Thu, 13 Jun 2024 02:35:49 +0000
Message-ID: <315113.rc1637410107@nixpkgs.nixlore.dev>
In-Reply-To: <315113.patch.2c9f6929847c@nixpkgs.nixlore.dev>
References: <315113@nixpkgs.nixlore.dev> <315113.patch.2c9f6929847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315113#discussion_r1637410107
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfeed/default.nix b/pkgs/development/python-modules/rfeed/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-qpUG8oZrdPWjItOUoUpjwZpoJcLZR1X/GdRt0eJDSBk=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Extensible RSS 2.0 Feed Generator written in Python.";
> +    downloadPage = "https://github.com/svpino/rfeed/releases";
> +    homepage = "https://github.com/svpino/rfeed";
> +    license = with licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
for only one license, it's ok to set it directly.
