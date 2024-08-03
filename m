From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dezoomify-rs: init at 2.12.4
Date: Sat, 03 Aug 2024 00:53:34 +0000
Message-ID: <330389.rc1702422446@nixpkgs.nixlore.dev>
In-Reply-To: <330389.patch.fc83b7abbdca@nixpkgs.nixlore.dev>
References: <330389@nixpkgs.nixlore.dev> <330389.patch.fc83b7abbdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330389#discussion_r1702422446
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dezoomify-rs/package.nix b/pkgs/by-name/de/dezoomify-rs/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Zoomable image downloader for Google Arts & Culture, Zoomify, IIIF, and others";
> +    homepage = "https://github.com/lovasoa/dezoomify-rs/";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ fsagbuya ];
> +    mainProgram = "dezoomify-rs";
> +  };

- #208242
```suggestion
  meta = {
    description = "Zoomable image downloader for Google Arts & Culture, Zoomify, IIIF, and others";
    homepage = "https://github.com/lovasoa/dezoomify-rs/";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ fsagbuya ];
    mainProgram = "dezoomify-rs";
  };
```
