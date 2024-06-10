From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batmon: init at 0.0.1
Date: Mon, 10 Jun 2024 20:38:45 +0000
Message-ID: <318868.rc1633802030@nixpkgs.nixlore.dev>
In-Reply-To: <318868.patch.b8e73f70085d@nixpkgs.nixlore.dev>
References: <318868@nixpkgs.nixlore.dev> <318868.patch.b8e73f70085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318868#discussion_r1633802030
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-+kjDNQKlaoI5fQ5FqYF6IPCKeE92WKxIhVCKafqfE0o=";
> +  };
> +  cargoSha256 = "sha256-DJpWBset6SW7Ahg60+Tu1VpH34LcVOyrEs9suKyTE9g=";
> +
> +  meta = with lib; {
> +    description = "An interactive viewer, similar to top, htop and other *top utilities, but about the batteries installed in your notebook.";

```suggestion
    description = " Interactive batteries viewer ";
    longDescription = ''
      An interactive viewer, similar to top, htop and other *top utilities,
      but about the batteries installed in your notebook.
    '';
```
