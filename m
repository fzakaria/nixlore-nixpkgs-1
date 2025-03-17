From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Isobiscuit package
Date: Mon, 17 Mar 2025 18:41:40 +0000
Message-ID: <390678.rc1999405799@nixpkgs.nixlore.dev>
In-Reply-To: <390678.patch.a2274f541283@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev> <390678.patch.a2274f541283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678#discussion_r1999405799
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits. ";
> +    homepage = "https://github.com/isobiscuit/isobiscuit";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ trollmii ];
> +  };

```suggestion
  meta = {
    description = "Tool for virtualizing isolated processes";
    homepage = "https://github.com/isobiscuit/isobiscuit";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ trollmii ];
  };
```
