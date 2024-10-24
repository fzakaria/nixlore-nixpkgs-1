From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-nuke: from rebuy-de/aws-nuke to ekristen/aws-nuke
Date: Thu, 24 Oct 2024 16:44:33 +0000
Message-ID: <346590.rc1815377896@nixpkgs.nixlore.dev>
In-Reply-To: <346590.patch.4dee44eec98b@nixpkgs.nixlore.dev>
References: <346590@nixpkgs.nixlore.dev> <346590.patch.4dee44eec98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346590#discussion_r1815377896
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-nuke/default.nix b/pkgs/tools/admin/aws-nuke/default.nix
> @@ -1,21 +1,21 @@
> [...]
> +  fetchFromGitHub,
> +  installShellFiles,
>  }:
> -
>  buildGoModule rec {
>    pname = "aws-nuke";
> -  version = "2.25.0";
> +  version = "3.26.0";

```suggestion
  version = "3.29.1";
```
This is the latest version.
