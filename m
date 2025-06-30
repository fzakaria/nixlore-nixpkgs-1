From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Mon, 30 Jun 2025 18:47:23 +0000
Message-ID: <421305.rc2175684786@nixpkgs.nixlore.dev>
In-Reply-To: <421305.patch.ce00c9e1ae26@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev> <421305.patch.ce00c9e1ae26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305#discussion_r2175684786
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsv/default.nix b/pkgs/development/python-modules/tsv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [ "tsv" ];
> +
> +  meta = with lib; {
> +    description = "Tab-Separated Value IO Library";
> +    homepage = "https://github.com/adamnovak/tsv";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ Luflosi ];
> +  };

```suggestion
  meta = {
    description = "Tab-Separated Value IO Library";
    homepage = "https://github.com/adamnovak/tsv";
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ Luflosi ];
  };
```
