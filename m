From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Sun, 27 Oct 2024 12:58:54 +0000
Message-ID: <344922.rc1818084977@nixpkgs.nixlore.dev>
In-Reply-To: <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1818084977
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    homepage = "https://www.sview.ru/en/";
> +    license = with licenses; [
> +      cc-by-40
> +      gpl3Only
> +    ];
> +    maintainers = with maintainers; [ mx2uller ];
> +    mainProgram = "sview";
> +    platforms = platforms.linux;

Supposedly it also works on Mac and Windows. It is okay to leave it as is if you can't test those platforms
