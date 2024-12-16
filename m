From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Harlequin fails to start with theme-related error message
Date: Mon, 16 Dec 2024 12:28:19 +0000
Message-ID: <364867.c2545499631@nixpkgs.nixlore.dev>
In-Reply-To: <364867@nixpkgs.nixlore.dev>
References: <364867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364867#issuecomment-2545499631
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked Harlequin's main dev, and the upgrade to 0.86 is in progress. We will have to wait before we can update (possibly will be fixed early next year). Seems like the changes are significant.

https://github.com/tconbeer/harlequin/discussions/712#discussioncomment-11566744

In the mean time, harlequin can run with:

```bash
nix run github:nixos/nixpkgs/9f3d02d510042068aee542cf27e66c1dc919e711#harlequin
```
