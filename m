From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.15.0 -> 0.15.1
Date: Mon, 17 Feb 2025 15:11:51 +0000
Message-ID: <382690.c2663403364@nixpkgs.nixlore.dev>
In-Reply-To: <382690@nixpkgs.nixlore.dev>
References: <382690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382690#issuecomment-2663403364
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp note that the branch you pushed the update to is not in your fork of Nixpkgs. Please make sure it is deleted after the PR is merged :). Other then that, tested the updated locally and it runs fine for me. Only got this peculiar warning on startup:

```
warning: queue 0x56.... destroyed while proxies still attached:
  wl_registry#31 still attached
```

Also present with the current `alacritty`.
