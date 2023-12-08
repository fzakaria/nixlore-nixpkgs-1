From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian-export: init at 23.12.0
Date: Fri, 08 Dec 2023 22:36:24 +0000
Message-ID: <272989.rc1421079209@nixpkgs.nixlore.dev>
In-Reply-To: <272989.patch.c05edb05f95b@nixpkgs.nixlore.dev>
References: <272989@nixpkgs.nixlore.dev> <272989.patch.c05edb05f95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272989#discussion_r1421079209
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-export/package.nix b/pkgs/by-name/ob/obsidian-export/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "sha256-lkqoMFasHpfhmVd3dlYd/TKIBIDzqMbsxfigpeJq0w8=";
> +
> +  meta = with lib; {
> +    description = "Rust library and CLI to export an Obsidian vault to regular Markdown";
> +    homepage = "https://github.com/zoni/${pname}";
> +    license = licenses.bsd2Patent;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ programmerino ];

```suggestion
    maintainers = with maintainers; [ programmerino ];
    mainProgram = "obsidian-export";
```
