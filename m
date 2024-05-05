From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Sun, 05 May 2024 21:53:37 +0000
Message-ID: <309388.c2094963973@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2094963973
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix store diff-closures /nix/var/nix/profiles/system-72-link /nix/var/nix/profiles/system-7
5-link
bcachefs-tools: 1.4.1 → 1.7.0, -1554.5 KiB
btrfs-progs: 6.8 → 6.8.1
crun: 1.14.4 → 1.15, +14.5 KiB
extra: -903.2 KiB
fwupd: 1.9.18 → 1.9.19
initrd-linux: -345.6 KiB
javascript-grammar: ∅ → 0.0.0+rev=fff4560, +635.9 KiB
lua: ∅ → 5.1.5, +1004.3 KiB
lua5.1-luassert: ∅ → 1.9.0-1, +118.5 KiB
lua5.1-say-scm: ∅ → 1, +10.7 KiB
nix-grammar: ∅ → 0.0.0+rev=b3cda61, +106.2 KiB
nixos-system-nixos: 24.05.20240503.e96601e → 24.05.20240505.9f5a6d7
notmuch: +105.5 KiB
notmuch-vim: ∅ → ε
openfortivpn: 1.21.0 → 1.22.0
ruby3.1-date: ∅ → 3.3.4, +937.5 KiB
ruby3.1-mail: ∅ → 2.8.1, +3731.7 KiB
ruby3.1-mini_mime: ∅ → 1.1.5, +241.1 KiB
ruby3.1-net-imap: ∅ → 0.4.10, +594.4 KiB
ruby3.1-net-pop: ∅ → 0.1.2, +40.7 KiB
ruby3.1-net-protocol: ∅ → 0.2.2, +25.6 KiB
ruby3.1-net-smtp: ∅ → 0.5.0, +55.7 KiB
ruby3.1-timeout: ∅ → 0.4.1, +15.8 KiB
source: +121.4 KiB
typescript-grammar: ∅ → 0.0.0+rev=b00b8eb, +2285.3 KiB
vimplugin-gen.nvim: ∅ → 2024-05-03, +27.1 KiB
vimplugin-lua5.1-plenary.nvim-scm: ∅ → 1-unstable-2024-03-25, +443.6 KiB
vimplugin-nvim-treesitter: ∅ → 2024-04-20, +1860.1 KiB
vimplugin-treesitter-grammar: ∅ → ε
vte: 0.76.0 → 0.76.1
zfs-user: 2.2.3 → 2.2.4, +13.7 KiB
```
