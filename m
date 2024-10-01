From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerbeetle: 0.16.2 -> 0.16.3
Date: Tue, 01 Oct 2024 02:23:55 +0000
Message-ID: <345416.rc1782032872@nixpkgs.nixlore.dev>
In-Reply-To: <345416.patch.7dd3a665b7d1@nixpkgs.nixlore.dev>
References: <345416@nixpkgs.nixlore.dev> <345416.patch.7dd3a665b7d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345416#discussion_r1782032872
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -11,13 +11,13 @@ let
>      if stdenvNoCC.hostPlatform.isDarwin then "universal-macos" else stdenvNoCC.hostPlatform.system;
>    hash = builtins.getAttr platform {
>      "universal-macos" = "sha256-VtKM+Fw1yy0KYvbtxerYykEbYv1hCc81ckfETH36vCU=";

```suggestion
    "universal-macos" = "sha256-UfGVPPJAx+2oi+LwoLBfBPDFvcAbHlSxFReQ+PoKZ+0=";
```
