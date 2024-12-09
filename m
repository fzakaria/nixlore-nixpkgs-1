From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Mon, 09 Dec 2024 22:33:54 +0000
Message-ID: <363626.rc1876857043@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1876857043
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/package.nix b/pkgs/by-name/mu/multipass/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  commonMeta = with lib; {
> +    homepage = "https://multipass.run";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ jnsgruk ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
  commonMeta = {
    homepage = "https://multipass.run";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ jnsgruk ];
    platforms = [ "x86_64-linux" ];
  };
```
Nit
