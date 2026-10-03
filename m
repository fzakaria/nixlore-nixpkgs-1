From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sat, 03 Oct 2026 17:02:54 +0000
Message-ID: <560397.rc4174039473@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4174039473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003170254.S2AbUhnKKXxsXhDNV2KiM_LfM-h69lF0RJaRIzmn5_Q@z>

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -51,9 +147,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      downloadPage = "https://github.com/Suwayomi/Suwayomi-Server/releases";
>      changelog = "https://github.com/Suwayomi/Suwayomi-Server/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Suwayomi/Suwayomi-Server/releases/tag/${finalAttrs.src.tag}";
```
