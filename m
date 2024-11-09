From: "vandrw" <vandrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Sat, 09 Nov 2024 20:00:48 +0000
Message-ID: <346040.rc1835510037@nixpkgs.nixlore.dev>
In-Reply-To: <346040.rc1835492110@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev> <346040.rc1835492110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1835510037
X-GitHub-Login: vandrw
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

I see! Apologies, I assumed that this would be the software maintainer, and not the Nix package one. I will add myself to the list, and let the main developer step in if he wishes to maintain it later.

Thank you very much for your guidance!
