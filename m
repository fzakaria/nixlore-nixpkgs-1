From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glider: init at 0.16.3
Date: Fri, 19 Apr 2024 16:27:20 +0000
Message-ID: <295219.rc1572632271@nixpkgs.nixlore.dev>
In-Reply-To: <295219.patch.e0a91b293b73@nixpkgs.nixlore.dev>
References: <295219@nixpkgs.nixlore.dev> <295219.patch.e0a91b293b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295219#discussion_r1572632271
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glider/package.nix b/pkgs/by-name/gl/glider/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nadoo/glider";
> +    description = "Forward proxy with multiple protocols support";
> +    license = licenses.gpl3Only;
> +    mainProgram = "glider";
> +    maintainers = with maintainers; [ oluceps ];

```suggestion
    maintainers = with maintainers; [ oluceps ];
    platforms = platforms.linux;
```
