From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexpatch: init at 1.9.4
Date: Tue, 31 Dec 2024 11:55:46 +0000
Message-ID: <369642.rc1900077007@nixpkgs.nixlore.dev>
In-Reply-To: <369642.patch.65c8af3bb299@nixpkgs.nixlore.dev>
References: <369642@nixpkgs.nixlore.dev> <369642.patch.65c8af3bb299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369642#discussion_r1900077007
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    longDescription = ''
> +      HexPatch is a binary patcher and editor with a terminal user interface (TUI),
> +      capable of disassembling instructions and assembling patches. It supports a
> +      variety of architectures and file formats, and can edit remote files
> +      via SSH.
> +    '';
> +    homepage = "https://etto48.github.io/HexPatch/";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://etto48.github.io/HexPatch/";
    changelog = "https://github.com/Etto48/HexPatch/releases/tag/v${version}";
    license = lib.licenses.mit;
```
