From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: init at 3.7.0
Date: Tue, 29 Oct 2024 11:46:19 +0000
Message-ID: <295634.rc1820642900@nixpkgs.nixlore.dev>
In-Reply-To: <295634.patch.1ca1f67dd28c@nixpkgs.nixlore.dev>
References: <295634@nixpkgs.nixlore.dev> <295634.patch.1ca1f67dd28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295634#discussion_r1820642900
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A socks5 / HTTP / HTTPS proxy to bypass censorship";
> +    homepage = "https://github.com/enfein/mieru";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ oluceps ];
> +    mainProgram = "mieru";
> +  };

```suggestion
  meta = {
    description = "Socks5 / HTTP / HTTPS proxy to bypass censorship";
    homepage = "https://github.com/enfein/mieru";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ oluceps ];
    mainProgram = "mieru";
  };
```
