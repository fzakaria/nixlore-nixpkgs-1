From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Mon, 30 Jun 2025 18:46:55 +0000
Message-ID: <421305.rc2175684243@nixpkgs.nixlore.dev>
In-Reply-To: <421305.patch.726f5db11721@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev> <421305.patch.726f5db11721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305#discussion_r2175684243
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rebiber/default.nix b/pkgs/development/python-modules/rebiber/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [ "rebiber" ];
> +
> +  meta = with lib; {
> +    description = "Simple tool to update bib entries with their official information (e.g., DBLP or the ACL anthology)";
> +    homepage = "https://github.com/yuchenlin/rebiber";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ Luflosi ];
> +  };

```suggestion
  meta = {
    description = "Simple tool to update bib entries with their official information (e.g., DBLP or the ACL anthology)";
    homepage = "https://github.com/yuchenlin/rebiber";
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ Luflosi ];
  };
```
