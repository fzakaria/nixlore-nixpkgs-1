From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thcrap-steam-proton-wrapper: init at 0-unstable-2024-04-03
Date: Mon, 08 Apr 2024 16:44:52 +0000
Message-ID: <301845.rc1556138861@nixpkgs.nixlore.dev>
In-Reply-To: <301845.patch.b0fbe664b2c9@nixpkgs.nixlore.dev>
References: <301845@nixpkgs.nixlore.dev> <301845.patch.b0fbe664b2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301845#discussion_r1556138861
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = ''A wrapper script for launching the official Touhou games on Steam with patches through Proton on GNU/Linux'';
> +    homepage = "https://github.com/tactikauan/thcrap-steam-proton-wrapper";
> +    license = lib.licenses.unlicense;
> +    maintainers = with lib.maintainers; [ashuramaruzxc];
> +    platforms = ["x86_64-linux" "aarch64-linux"];

```suggestion
    maintainers = with lib.maintainers; [ ashuramaruzxc ];
    platforms = [ "x86_64-linux" "aarch64-linux" ];
```
