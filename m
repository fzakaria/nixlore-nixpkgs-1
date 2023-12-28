From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsify: init at 2.0.1
Date: Thu, 28 Dec 2023 22:38:18 +0000
Message-ID: <274845.rc1437907734@nixpkgs.nixlore.dev>
In-Reply-To: <274845.patch.b5162bfa84e0@nixpkgs.nixlore.dev>
References: <274845@nixpkgs.nixlore.dev> <274845.patch.b5162bfa84e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274845#discussion_r1437907734
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parsify/package.nix b/pkgs/by-name/pa/parsify/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Next generation notepad-based calculator, built with extendibility and privacy in mind.";
> +    homepage = "https://parsify.app/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ kashw2 ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    mainProgram = "parsify";
```
