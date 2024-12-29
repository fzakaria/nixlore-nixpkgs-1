From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Sun, 29 Dec 2024 22:21:46 +0000
Message-ID: <356098.rc1899201155@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899201155
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crproxy/package.nix b/pkgs/by-name/cr/crproxy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "CRProxy (Container Registry Proxy) is a generic image proxy";
> +    homepage = "https://github.com/DaoCloud/crproxy";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ SenseT ];

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ SenseT ];
```
