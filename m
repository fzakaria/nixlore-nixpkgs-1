From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httpyac: init at 6.16.6
Date: Mon, 03 Feb 2025 12:34:34 +0000
Message-ID: <379077.rc1939305196@nixpkgs.nixlore.dev>
In-Reply-To: <379077.patch.e27259d985d2@nixpkgs.nixlore.dev>
References: <379077@nixpkgs.nixlore.dev> <379077.patch.e27259d985d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379077#discussion_r1939305196
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anweber.vscode-httpyac/default.nix b/pkgs/applications/editors/vscode/extensions/anweber.vscode-httpyac/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  vscode-utils,
> +  httpyac,
> +}:
> +
> +let
> +  tag = "6.16.6";

```suggestion
  tag = "6.16.6";
```
Why not `version` ?
(obviously not a big deal)
