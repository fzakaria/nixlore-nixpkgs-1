From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autokbisw: init at 2.0.1
Date: Sat, 15 Mar 2025 19:11:26 +0000
Message-ID: <390096.rc1997239664@nixpkgs.nixlore.dev>
In-Reply-To: <390096.patch.c6ade62fdbfe@nixpkgs.nixlore.dev>
References: <390096@nixpkgs.nixlore.dev> <390096.patch.c6ade62fdbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390096#discussion_r1997239664
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokbisw/package.nix b/pkgs/by-name/au/autokbisw/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $(swiftpmBinPath)/autokbisw $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Automatic keyboard input language switching for macOS.";
> +    homepage = "https://github.com/ohueter/autokbisw";

```suggestion
    homepage = "https://github.com/ohueter/autokbisw";
    changelog = "https://github.com/ohueter/autokbisw/releases/tag/${version}";
```
