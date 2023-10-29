From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added candy-icons icon package
Date: Sun, 29 Oct 2023 23:18:27 +0000
Message-ID: <264047.rc1375533594@nixpkgs.nixlore.dev>
In-Reply-To: <264047.r1703058276@nixpkgs.nixlore.dev>
References: <264047@nixpkgs.nixlore.dev> <264047.r1703058276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264047#discussion_r1375533594
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "An icon theme colored with sweet gradients";
> +    homepage = "https://github.com/EliverLara/candy-icons";
> +    license = with licenses; [ gpl3 ];
> +    maintainers = with maintainers; [ eneoli ];

Seems to be a missing `}` here? Also, let's set platforms as well!

```suggestion
    maintainers = with maintainers; [ eneoli ];
    platforms = platforms.all;
  };
```
