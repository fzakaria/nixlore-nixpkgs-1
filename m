From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haylxon: init at 1.0.0
Date: Mon, 22 Jul 2024 07:32:14 +0000
Message-ID: <328651.rc1686095238@nixpkgs.nixlore.dev>
In-Reply-To: <328651.patch.5e164bd35434@nixpkgs.nixlore.dev>
References: <328651@nixpkgs.nixlore.dev> <328651.patch.5e164bd35434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328651#discussion_r1686095238
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haylxon/package.nix b/pkgs/by-name/ha/haylxon/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Save screenshots of urls and webpages from terminal";
> +    homepage = "https://github.com/pwnwriter/haylxon";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ scientiac ];
> +    mainProgram = "hxn";
> +  };

```suggestion
  meta = {
    description = "Save screenshots of urls and webpages from terminal";
    homepage = "https://github.com/pwnwriter/haylxon";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ scientiac ];
    mainProgram = "hxn";
  };
```
see #208242
