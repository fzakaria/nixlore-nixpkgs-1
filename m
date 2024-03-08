From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyp: 1.1.0 -> 1.2.0
Date: Fri, 08 Mar 2024 02:12:08 +0000
Message-ID: <292693.rc1517078375@nixpkgs.nixlore.dev>
In-Reply-To: <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev> <292693.patch.cd975261c759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693#discussion_r1517078375
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyp/default.nix b/pkgs/development/python-modules/pyp/default.nix
> @@ -1,56 +1,68 @@
> [...]
> -  meta = with lib; {
> -    description = "Easily run Python at the shell! Magical, but never mysterious";
> -    homepage = "https://github.com/hauntsaninja/pyp";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ rmcgibbo ];
> -   };
> -}
> +    disabled = pythonOlder "3.6";

```suggestion
    disabled = pythonOlder "3.8";
```
https://github.com/hauntsaninja/pyp/blob/4dc0ea8ad9bae5df116117e826de0cd1b2bbff77/pyproject.toml#L17
