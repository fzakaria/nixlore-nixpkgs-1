From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 01:35:25 +0000
Message-ID: <319818.rc1641591526@nixpkgs.nixlore.dev>
In-Reply-To: <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641591526
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/CleverCloud/clever-tools";
> +    description = "Deploy on Clever Cloud and control you applications, add-ons, services from command line";
> +    license = licenses.asl20;
> +    changelog = "https://github.com/CleverCloud/clever-tools/blob/${version}/CHANGELOG.md";
> +    maintainers = with maintainers;
> +      [ floriansanderscc ];

```suggestion
    maintainers = with maintainers; [ floriansanderscc ];
```

Short lists, normally written inline
