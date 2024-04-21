From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.github.copilot: 1.172.758 -> 1.180.827
Date: Sun, 21 Apr 2024 14:46:55 +0000
Message-ID: <305633.rc1573791853@nixpkgs.nixlore.dev>
In-Reply-To: <305633.patch.f150dbaf814f@nixpkgs.nixlore.dev>
References: <305633@nixpkgs.nixlore.dev> <305633.patch.f150dbaf814f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305633#discussion_r1573791853
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1773,8 +1773,8 @@ let
>          mktplcRef = {
>            publisher = "github";
>            name = "copilot-chat";
> -          version = "0.13.2024022301"; # compatible with vscode >= 1.87
> -          hash = "sha256-WdojLEdrg6iqTH/cNPEWb6VEfk+gIHh2M5GHrAURjy8=";
> +          version = "0.14.2024032901";  # copatible with vscode 1.88.1
> +          sha256 = "11148fibdhl86gaqswvk4rd8dqhxm430ng4qwl7lr3xrcch7p8zv";

```suggestion
          hash = "11148fibdhl86gaqswvk4rd8dqhxm430ng4qwl7lr3xrcch7p8zv";
```
Use SRI.
