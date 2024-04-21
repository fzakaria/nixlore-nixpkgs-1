From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.github.copilot: 1.172.758 -> 1.180.827
Date: Sun, 21 Apr 2024 14:46:45 +0000
Message-ID: <305633.rc1573791751@nixpkgs.nixlore.dev>
In-Reply-To: <305633.patch.f150dbaf814f@nixpkgs.nixlore.dev>
References: <305633@nixpkgs.nixlore.dev> <305633.patch.f150dbaf814f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305633#discussion_r1573791751
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1756,8 +1756,8 @@ let
>          mktplcRef = {
>            publisher = "github";
>            name = "copilot";
> -          version = "1.172.758";
> -          hash = "sha256-sK3IiA4mQ6Hse+UpZ81Zb5iBSREzTrs7ypsfGbJiXm4=";
> +          version = "1.180.827";
> +          sha256 = "0b3jc5h9gimyqfq87axhdwdskajqy54b9gmc04i144v8s5mnf38w";

```suggestion
          hash = "0b3jc5h9gimyqfq87axhdwdskajqy54b9gmc04i144v8s5mnf38w";
```
Use SRI.
