From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell-editor-services: init at 4.1.0
Date: Tue, 17 Dec 2024 22:43:53 +0000
Message-ID: <365312.rc1889330750@nixpkgs.nixlore.dev>
In-Reply-To: <365312.patch.c0c964d8ae68@nixpkgs.nixlore.dev>
References: <365312@nixpkgs.nixlore.dev> <365312.patch.c0c964d8ae68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365312#discussion_r1889330750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powershell-editor-services/package.nix b/pkgs/by-name/po/powershell-editor-services/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = "powershell-editor-services";
> +  version = "4.1.0";
> +
> +  src = fetchzip {
> +    name = repo;
> +    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/${repo}.zip";

```suggestion

stdenvNoCC.mkDerivation rec {
  pname = "powershell-editor-services";
  version = "4.1.0";

  src = fetchzip {
    url = "https://github.com/PowerShell/PowerShellEditorServices/releases/download/v${version}/PowerShellEditorServices.zip";
```
