From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fertilizer: init at 0.3.0
Date: Mon, 23 Dec 2024 02:43:12 +0000
Message-ID: <366988.rc1895177688@nixpkgs.nixlore.dev>
In-Reply-To: <366988.patch.3fde601cf079@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev> <366988.patch.3fde601cf079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988#discussion_r1895177688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    flask
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "fertilizer" ];
> +
> +  meta = {
> +    description = "A cross-seeding tool for music";

```suggestion
    description = "Cross-seeding tool for music";
```
