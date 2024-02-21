From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: remove link to adult content
Date: Wed, 21 Feb 2024 02:18:47 +0000
Message-ID: <289418.rc1496783920@nixpkgs.nixlore.dev>
In-Reply-To: <289418.patch.d7cfbcb37a32@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev> <289418.patch.d7cfbcb37a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418#discussion_r1496783920
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
> 
>    meta = {
>      homepage = "https://github.com/RicterZ/nhentai";
> -    description = "nHentai is a CLI tool for downloading doujinshi from <http://nhentai.net>";
> +    description = "nHentai is a CLI tool for downloading doujinshi";

```suggestion
    description = "CLI tool for downloading doujinshi from adult site(s)";
```

"from adult site(s)" as you suggested seems more succinct and gets the point across.
Removing the reference to the package name as per https://nixos.org/manual/nixpkgs/unstable/#var-meta-description:
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.

As for the by-name check, it's fine to move it, in a separate commit.
