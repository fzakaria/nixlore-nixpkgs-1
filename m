From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resonance: init at 0-unstable-2023-06-06
Date: Wed, 31 Jan 2024 11:25:23 +0000
Message-ID: <285241.rc1472686625@nixpkgs.nixlore.dev>
In-Reply-To: <285241.patch.8c55ddd36700@nixpkgs.nixlore.dev>
References: <285241@nixpkgs.nixlore.dev> <285241.patch.8c55ddd36700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285241#discussion_r1472686625
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Intuitive GTK4/LibAdwaita music player";
> +    homepage = "https://github.com/nate-xyz/resonance";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
