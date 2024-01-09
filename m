From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-for-go: init at `unstable-2023-09-06`
Date: Tue, 09 Jan 2024 12:50:16 +0000
Message-ID: <279800.rc1446054216@nixpkgs.nixlore.dev>
In-Reply-To: <279800.patch.8f6f6b4eac40@nixpkgs.nixlore.dev>
References: <279800@nixpkgs.nixlore.dev> <279800.patch.8f6f6b4eac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279800#discussion_r1446054216
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-for-go/package.nix b/pkgs/by-name/c-/c-for-go/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorHash = "sha256-u/GWniw5UQBOtnj3ErdxL80j2Cv6cbMwvP1im3dZ2cM=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/xlab/c-for-go";
> +    description = "Automatic C-Go Bindings Generator for the Go Programming Language ";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ msanft ];
> +  };

add `mainProgram`
