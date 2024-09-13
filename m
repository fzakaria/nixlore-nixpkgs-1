From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] excalidraw_export: init at v1.1.0
Date: Fri, 13 Sep 2024 22:01:05 +0000
Message-ID: <341078.rc1759559711@nixpkgs.nixlore.dev>
In-Reply-To: <341078.patch.37ffee83aeea@nixpkgs.nixlore.dev>
References: <341078@nixpkgs.nixlore.dev> <341078.patch.37ffee83aeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341078#discussion_r1759559711
X-GitHub-Login: tomodachi94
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

```suggestion
    description = "CLI to export Excalidraw drawings to SVG and PDF";
```
For consistency, we omit trailing punctuation in the description: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

This description is otherwise great though :)
