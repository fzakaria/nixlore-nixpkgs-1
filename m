From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2025-02-15
Date: Sat, 15 Feb 2025 14:58:19 +0000
Message-ID: <382327.c2660960473@nixpkgs.nixlore.dev>
In-Reply-To: <382327@nixpkgs.nixlore.dev>
References: <382327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382327#issuecomment-2660960473
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error:
       … while evaluating the attribute 'aw-watcher-vim'
         at /Users/khaneliman/github/nixpkgs/pkgs/applications/editors/vim/plugins/overrides.nix:222:3:
          221|
          222|   aw-watcher-vim = super.aw-watcher-vim.overrideAttrs {
             |   ^
          223|     patches = [

       error: attribute 'aw-watcher-vim' missing
       at /Users/khaneliman/github/nixpkgs/pkgs/applications/editors/vim/plugins/overrides.nix:222:20:
          221|
          222|   aw-watcher-vim = super.aw-watcher-vim.overrideAttrs {
             |                    ^
          223|     patches = [
```

Looks like a few plugins got removed from generated
