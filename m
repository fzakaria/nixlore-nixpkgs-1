From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-tls: init at 0.2.25
Date: Fri, 19 Apr 2024 16:35:29 +0000
Message-ID: <295581.rc1572640415@nixpkgs.nixlore.dev>
In-Reply-To: <295581.patch.44682450e834@nixpkgs.nixlore.dev>
References: <295581@nixpkgs.nixlore.dev> <295581.patch.44682450e834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295581#discussion_r1572640415
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-tls/package.nix b/pkgs/by-name/sh/shadow-tls/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ihciah/shadow-tls";
> +    description = "A proxy to expose real tls handshake to the firewall";
> +    license = licenses.mit;
> +    mainProgram = "shadow-tls";
> +    maintainers = with maintainers; [ oluceps ];

```suggestion
    maintainers = with maintainers; [ oluceps ];
    platforms = platforms.linux;
```
