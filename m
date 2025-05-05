From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fancy-cat: init at 0.4.0
Date: Mon, 05 May 2025 06:18:39 +0000
Message-ID: <390759.rc2072891637@nixpkgs.nixlore.dev>
In-Reply-To: <390759.rc2072617318@nixpkgs.nixlore.dev>
References: <390759@nixpkgs.nixlore.dev> <390759.rc2072617318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390759#discussion_r2072891637
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "PDF viewer for terminals using the Kitty image protocol";
> +    homepage = "https://github.com/freref/fancy-cat";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ ciflire ];
> +    mainProgram = "fancy-cat";
> +    inherit (zig.meta) platforms;
> +  };
> +}

Thanks I was looking for a way to do smth like that but i was not familiar enough with the syntax
