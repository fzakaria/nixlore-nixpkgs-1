From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature Request] tmux: Add ability to add own configureFlags
Date: Sun, 19 Nov 2023 08:46:15 +0000
Message-ID: <268472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268472
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It is not a bug, more like feature request. 
As stated at https://www.arewesixelyet.com/#tmux tmux actually supports sixel if enabled at compile. So I would like to be able to add own flags or option for tmux `./configure` with this flag.

Why I would like sixel? To be able to ditch file manager GUI and use TUI like yazi and infrequent previewing pictures in terminal

### Expected behavior
`programs.tmux.configureFlags = [ "--enable-sixel" ]`

Or

`programs.tmux.enableSixel = true;`

### Notify maintainers

@tobias-hammerschmidt 
@fpletz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268472
