From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.rime: fix build error in darwin
Date: Thu, 27 Jun 2024 15:38:11 +0000
Message-ID: <322873.r2145781528@nixpkgs.nixlore.dev>
In-Reply-To: <322873@nixpkgs.nixlore.dev>
References: <322873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322873#pullrequestreview-2145781528
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully build on `aarch64-darwin`

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/322873/merge#emacsPackages.rime" --print-out-paths
/nix/store/jnqapgkanz772gk1d294nzpd80r0abcd-emacs-rime-20240130.1427
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
