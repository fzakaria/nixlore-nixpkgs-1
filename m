From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Sat, 09 Nov 2024 19:12:01 +0000
Message-ID: <346040.rc1835492110@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1835492110
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      HexPatch is a binary patcher and editor with terminal user interface (TUI),
> +      capable of disassembling instructions and assembling patches. It supports a
> +      variety of architectures and file formats, and can edit remote files
> +      via SSH.
> +    '';
> +    homepage = "https://etto48.github.io/HexPatch/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Etto48 ];

You need to create an entry in [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for this to work. Make sure to do it in a separate commit.
