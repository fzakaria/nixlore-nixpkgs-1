From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moproxy: init at 0.5.1
Date: Tue, 09 Apr 2024 13:59:25 +0000
Message-ID: <295233.rc1557681140@nixpkgs.nixlore.dev>
In-Reply-To: <295233.patch.73d301f01baa@nixpkgs.nixlore.dev>
References: <295233@nixpkgs.nixlore.dev> <295233.patch.73d301f01baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295233#discussion_r1557681140
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moproxy/package.nix b/pkgs/by-name/mo/moproxy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sorz/moproxy";
> +    description = "A transparent TCP to SOCKSv5/HTTP proxy on Linux written in Rust";
> +    license = licenses.mit;
> +    mainProgram = "moproxy";
> +    maintainers = with maintainers; [ oluceps ];

```suggestion
    maintainers = with maintainers; [ oluceps ];
    platforms = platforms.linux;
```
