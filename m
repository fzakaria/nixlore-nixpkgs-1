From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Thu, 30 May 2024 16:56:51 +0000
Message-ID: <315903.rc1621090920@nixpkgs.nixlore.dev>
In-Reply-To: <315903.patch.ad1b97b76a29@nixpkgs.nixlore.dev>
References: <315903@nixpkgs.nixlore.dev> <315903.patch.ad1b97b76a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315903#discussion_r1621090920
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-SRVXcdgtRpWqvO28CnUcx40nFJnG+Hd94Ezgaj5xK6A=";
> +  };
> +
> +  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
> +
> +  meta = with lib; {
> +    description = "Beautiful program to read your RSS/Atom feeds right in the terminal!";

```suggestion
    description = "Beautiful program to read your RSS/Atom feeds right in the terminal";
```
