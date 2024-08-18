From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: 2.0.0-rc.2 -> 1.7.1-unstable-2024-08-16
Date: Sun, 18 Aug 2024 03:14:12 +0000
Message-ID: <335334.c2295093759@nixpkgs.nixlore.dev>
In-Reply-To: <335334@nixpkgs.nixlore.dev>
References: <335334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335334#issuecomment-2295093759
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for this change, so that's why my tauri build fails on master lol

```bash
    @nix { "action": "setPhase", "phase": "buildPhase" }
    warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
    note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
    warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
    note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
        Error `tauri.conf.json` error on `build`: Additional properties are not allowed ('devPath', 'distDir', 'withGlobalTauri' were unexpected)
        Error `tauri.conf.json` error: Additional properties are not allowed ('package', 'tauri' were unexpected)
```
