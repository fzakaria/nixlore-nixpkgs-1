From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 15 Apr 2024 13:53:31 +0000
Message-ID: <284812.rc1565839609@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.2881fc236c21@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.2881fc236c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1565839609
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nist-feed/package.nix b/pkgs/by-name/ni/nist-feed/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Notification daemon for CVEs from the NIST National Vulnerability Database";
> +    homepage = "https://github.com/D3vil0p3r/NIST-Feed/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ octodi ];

```suggestion
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ octodi ];
```
