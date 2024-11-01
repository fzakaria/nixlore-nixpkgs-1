From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 02:14:57 +0000
Message-ID: <352663.rc1825353861@nixpkgs.nixlore.dev>
In-Reply-To: <352663.patch.3acd82ec7443@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.patch.3acd82ec7443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825353861
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "The modern API client that lives in your terminal.";
> +    mainProgram = "posting";
> +    homepage = "https://posting.sh/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jorikvanveen ];

```suggestion
    maintainers = with lib.maintainers; [ jorikvanveen ];
```
