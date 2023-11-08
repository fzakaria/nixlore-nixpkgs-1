From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wal-lang: init at rev 06498c3f5341ce687a37ad52647f300b72dff52a
Date: Wed, 08 Nov 2023 17:31:08 +0000
Message-ID: <266305.rc1386977539@nixpkgs.nixlore.dev>
In-Reply-To: <266305.patch.5018a73f9aec@nixpkgs.nixlore.dev>
References: <266305@nixpkgs.nixlore.dev> <266305.patch.5018a73f9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266305#discussion_r1386977539
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-parser/default.nix b/pkgs/development/python-modules/lark-parser/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-FZZ9sfEhQBPcplsRgHRQR7m+RX1z2iJPzaPZ3U6WoTg=";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lark-parser/lark";
> +    description = "Lark is a modern general-purpose parsing library for Python.";

```suggestion
    description = "A modern general-purpose parsing library";
```
