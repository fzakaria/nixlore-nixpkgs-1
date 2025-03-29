From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xee: init at 0.1.5
Date: Sat, 29 Mar 2025 20:42:46 +0000
Message-ID: <394358.rc2019979036@nixpkgs.nixlore.dev>
In-Reply-To: <394358.patch.440cfec75a7d@nixpkgs.nixlore.dev>
References: <394358@nixpkgs.nixlore.dev> <394358.patch.440cfec75a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394358#discussion_r2019979036
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xee/package.nix b/pkgs/by-name/xe/xee/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = {
> +    description = "XML Execution Engine written in Rust.";
> +    longDescription = ''
> +      Load XML documents, issue XPath expressions against them, including in
> +      a REPL, and pretty-print XML documents. A Swiss Army knife CLI for XML.
> +    '';
> +    homepage = "https://github.com/Paligo/xee";

```suggestion
    homepage = "https://github.com/Paligo/xee";
    changelog = "https://github.com/Paligo/xee/releases/tag/xee-v${finalAttrs.version}";
```
