From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Wed, 18 Oct 2023 19:53:08 +0000
Message-ID: <261889.rc1364448846@nixpkgs.nixlore.dev>
In-Reply-To: <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.patch.e3ae3bc2edc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1364448846
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Syntax aware cat utility";
> +    homepage = "https://github.com/foxfriends/syncat";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ mikaelfangel ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "syncat";
```
