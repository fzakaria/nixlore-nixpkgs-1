From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_trilium-next-desktop_and_trilium-next-serve?= =?utf-8?q?r_0.93.0_=E2=86=92_0.94.0?=
Date: Thu, 05 Jun 2025 11:50:58 +0000
Message-ID: <414207.c2943876690@nixpkgs.nixlore.dev>
In-Reply-To: <414207@nixpkgs.nixlore.dev>
References: <414207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414207#issuecomment-2943876690
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkunschke , a release will be coming soon.

In the meantime you can use the freshly baked Nix flake (special thanks to @FliegendeWurst) to target the upcoming release candidate:

```sh
nix run github:TriliumNext/Notes/develop
```
