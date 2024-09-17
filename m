From: "venikx" <venikx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Tue, 17 Sep 2024 15:12:12 +0000
Message-ID: <341078.rc1763430046@nixpkgs.nixlore.dev>
In-Reply-To: <341078.rc1759559711@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev> <341078.rc1759559711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#discussion_r1763430046
X-GitHub-Login: venikx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    cairo
> +    pango
> +  ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = {
> +    description = "CLI to export Excalidraw drawings to SVG and PDF.";

I wasn't sure about the merging policy (if things are getting squashed or not), so I amended the suggested changes with the previous commit.
