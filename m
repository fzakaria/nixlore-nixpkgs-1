From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Fri, 21 Mar 2025 07:09:37 +0000
Message-ID: <388272.rc2006979289@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r2006979289
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -6,38 +6,66 @@
>    stdenv,

```suggestion
  stdenv,
  git,
```
Fixes the CI failure
