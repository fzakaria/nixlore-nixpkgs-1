From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hatsu: init at 0.2.0
Date: Sun, 16 Jun 2024 03:33:43 +0000
Message-ID: <320173.rc1641602770@nixpkgs.nixlore.dev>
In-Reply-To: <320173.patch.0e2fd045d1e5@nixpkgs.nixlore.dev>
References: <320173@nixpkgs.nixlore.dev> <320173.patch.0e2fd045d1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320173#discussion_r1641602770
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Self-hosted & Fully-automated ActivityPub Bridge for Static Sites.";
> +    homepage = "https://github.com/importantimport/hatsu";
> +    license = licenses.agpl3Only;
> +    mainProgram = pname;
> +    maintainers = with maintainers; [ kwaa ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.agpl3Only;
    mainProgram = "hatsu";
    maintainers = with lib.maintainers; [ kwaa ];
    platforms = lib.platforms.linux;
```
