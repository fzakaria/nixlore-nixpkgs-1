From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: fix darwin build
Date: Mon, 26 Aug 2024 11:46:33 +0000
Message-ID: <336803.c2310010505@nixpkgs.nixlore.dev>
In-Reply-To: <336803@nixpkgs.nixlore.dev>
References: <336803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336803#issuecomment-2310010505
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, stupid me 🤦 

```
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixos-23.11
```

Didn't even realize I didn't update the channels in a while. When using flakes it doesn't matter but `nix-shell` uses channels. Sorry for the trouble.
