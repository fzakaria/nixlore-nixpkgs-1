From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2patchelf: init at 1.0.0
Date: Fri, 16 May 2025 07:48:03 +0000
Message-ID: <406377.rc2092523505@nixpkgs.nixlore.dev>
In-Reply-To: <406377.patch.3129e2b389b5@nixpkgs.nixlore.dev>
References: <406377@nixpkgs.nixlore.dev> <406377.patch.3129e2b389b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406377#discussion_r2092523505
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps2patchelf/package.nix b/pkgs/by-name/ps/ps2patchelf/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nugetDeps = ./deps.json;
> +
> +  projectFile = "PS2PatchElf/PS2PatchElf.csproj";
> +
> +  meta = {
> +    homepage = "https://github.com/CaptainSwag101/PS2PatchElf/";
> +    description = "A very basic tool for converting PCSX2 .pnach cheats to game executable patches";

```suggestion
    description = "Very basic tool for converting PCSX2 .pnach cheats to game executable patches";
```
