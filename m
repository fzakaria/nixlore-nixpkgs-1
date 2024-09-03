From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Tue, 03 Sep 2024 14:59:30 +0000
Message-ID: <337109.c2326751457@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2326751457
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error:

```
       error: The option `systemd.services.qbittorrent-nox.Wants' does not exist. Definition values:
       - In `/nix/store/k1z1bn2qrkdj7yvd1s5b7r93h1ygnbxc-source/nixos/modules/services/torrent/qbittorrent-nox.nix':
           [
             "network-online.target"
           ]
```

is `Wants` supposed to be lowercase?
