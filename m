From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.15 -> 0.6.16
Date: Thu, 17 Jul 2025 18:22:04 +0000
Message-ID: <425382.rc2214004898@nixpkgs.nixlore.dev>
In-Reply-To: <425382.patch.e63467437ce6@nixpkgs.nixlore.dev>
References: <425382@nixpkgs.nixlore.dev> <425382.patch.e63467437ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425382#discussion_r2214004898
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -108,8 +108,9 @@ python3Packages.buildPythonApplication rec {
>        boto3
>        chromadb
>        colbert-ai
> +      cryptography
> +      ddgs

Do we even have a this dependency packaged?

There is: [python313Packages.duckduckgo-search](https://search.nixos.org/packages?channel=25.05&size=50&sort=relevance&type=packages&query=ddgs)

not sure if it's the same.
