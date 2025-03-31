From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.0.5 -> 4.0.7
Date: Mon, 31 Mar 2025 07:32:30 +0000
Message-ID: <394681.c2765363115@nixpkgs.nixlore.dev>
In-Reply-To: <394681@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681#issuecomment-2765363115
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm, that mapnik builds fine with 50d3e8d3ac5680dc505547c7b3983e175a9dff64 reverted.
```
commit 2ee330270e50204335f4d7006a4c8251c7646f9b (HEAD -> mapnik-wo-tiledb-update)
Author: Ivan Mincik <ivan.mincik@gmail.com>
Date:   Mon Mar 31 09:18:55 2025 +0200

    Revert "tiledb: 2.18.2 -> 2.27.2"

    This reverts commit 50d3e8d3ac5680dc505547c7b3983e175a9dff64.
```
```
nix-build --argstr system aarch64-darwin -A mapnik
/nix/store/hriwab0gwpxs4hr9a79ljlmws8swfhhl-mapnik-4.0.5
```
