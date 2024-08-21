From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hebg: init 0.2.4
Date: Wed, 21 Aug 2024 13:30:13 +0000
Message-ID: <335566.rc1725059875@nixpkgs.nixlore.dev>
In-Reply-To: <335566.patch.b8393db28431@nixpkgs.nixlore.dev>
References: <335566@nixpkgs.nixlore.dev> <335566.patch.b8393db28431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335566#discussion_r1725059875
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hebg/default.nix b/pkgs/development/python-modules/hebg/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pytest-mock
> +  ];
> +
> +  meta = {
> +    description = "Hierarchial Explainations of Behavior as Graph";
> +    homepage = "https://github.com/IRLL/HEB_graphs";
> +    downloadPage = "https://github.com/IRLL/HEB_graphs";
> +    changelog = "https://github.com/IRLL/HEB_graphs/releases";

```suggestion
    changelog = "https://github.com/IRLL/HEB_graphs/releases/tag/${version}";
```
