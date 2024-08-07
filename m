From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlclient: init at 4.16.0
Date: Wed, 07 Aug 2024 17:30:30 +0000
Message-ID: <293173.rc1707519971@nixpkgs.nixlore.dev>
In-Reply-To: <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
References: <293173@nixpkgs.nixlore.dev> <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293173#discussion_r1707519971
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    license = {
> +      fullName = "Cendio End User License Agreement 3.2";
> +      url = "https://www.cendio.com/thinlinc/docs/legal/eula";
> +      free = false;
> +    };
> +    homepage = "https://www.cendio.com/";
> +    maintainers = with maintainers; [ shamilton ];
> +    platforms = platforms.linux;

```suggestion
    maintainers = with lib.maintainers; [ shamilton ];
    platforms = [ "x86_64-linux" ];
```
