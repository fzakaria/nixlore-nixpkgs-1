From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Thu, 17 Jul 2025 01:42:38 +0000
Message-ID: <415996.rc2211960390@nixpkgs.nixlore.dev>
In-Reply-To: <415996.patch.fa478f30cd05@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev> <415996.patch.fa478f30cd05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#discussion_r2211960390
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -106,19 +109,24 @@ let
>      url = "https://developer.download.nvidia.com/redist/optix/v7.4/OptiX-7.4.0-Include.zip";

OptiX needs update to 8.0.0 to match [upstream change](https://projects.blender.org/blender/blender/commit/0add3f31a259038b47a15d153eb984fc947f35e4). Please also update the comment above to e.g.:

```
# See build_files/config/pipeline_config.yaml in upstream source for version
```

since it’s now more accessible there.
