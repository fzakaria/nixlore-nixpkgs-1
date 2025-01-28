From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Tue, 28 Jan 2025 13:41:20 +0000
Message-ID: <377105.rc1932186701@nixpkgs.nixlore.dev>
In-Reply-To: <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev> <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#discussion_r1932186701
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  python312Packages,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +python312Packages.buildPythonApplication rec {
> +  pname = "vanguards";
> +  version = "0.3.1";

```suggestion
  version = "0.3.1-unstable-2023-10-31";
```
Since you use the latest commit and not the release
