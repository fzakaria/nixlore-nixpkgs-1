From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/auto-upgrade: add optional `onFailure` service
Date: Fri, 24 May 2024 08:09:54 +0000
Message-ID: <314002.c2128870728@nixpkgs.nixlore.dev>
In-Reply-To: <314002@nixpkgs.nixlore.dev>
References: <314002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314002#issuecomment-2128870728
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, you can already do this with
```nix
systemd.services.nixos-upgrade.onFailure = <...>;
```
