From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade-assistant: init at 0.5.820
Date: Mon, 11 Nov 2024 15:12:07 +0000
Message-ID: <352011.rc1836827801@nixpkgs.nixlore.dev>
In-Reply-To: <352011.patch.17cb1c22c66f@nixpkgs.nixlore.dev>
References: <352011@nixpkgs.nixlore.dev> <352011.patch.17cb1c22c66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352011#discussion_r1836827801
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upgrade-assistant/package.nix b/pkgs/by-name/up/upgrade-assistant/package.nix
> @@ -0,0 +1,16 @@
> +{ lib, buildDotnetGlobalTool, ... }:

```suggestion
{ lib, buildDotnetGlobalTool }:
```
