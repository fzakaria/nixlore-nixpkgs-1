From: "Libadoxon" <Libadoxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding some new vim plugins
Date: Sun, 03 Nov 2024 15:52:17 +0000
Message-ID: <353253.c2453474735@nixpkgs.nixlore.dev>
In-Reply-To: <353253@nixpkgs.nixlore.dev>
References: <353253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353253#issuecomment-2453474735
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I set the path in my home-manager config, which works perfectly:
```lua
require 'typst-preview'.setup {
  dependencies_bin = {
    ['tinymist'] = "${lib.getExe pkgs.tinymist}",
    ['websocat'] = "${lib.getExe pkgs.websocat}",
  }
}
```
