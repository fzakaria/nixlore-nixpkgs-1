From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thcrap-steam-proton-wrapper: init at 0-unstable-2024-04-03
Date: Fri, 05 Apr 2024 14:27:25 +0000
Message-ID: <301845.rc1553755814@nixpkgs.nixlore.dev>
In-Reply-To: <301845.patch.b0fbe664b2c9@nixpkgs.nixlore.dev>
References: <301845@nixpkgs.nixlore.dev> <301845.patch.b0fbe664b2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301845#discussion_r1553755814
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = ''A wrapper script for launching the official Touhou games on Steam with patches through Proton on GNU/Linux'';
> +    longDescription = ''For further usage please visit https://github.com/tactikauan/thcrap-steam-proton-wrapper'';
> +    homepage = "https://github.com/tactikauan/thcrap-steam-proton-wrapper";
> +    changelog = "https://github.com/tactikauan/thcrap-steam-proton-wrapper/${version}";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ashuramaruzxc];

```suggestion
    maintainers = with lib.maintainers; [ashuramaruzxc];
```
