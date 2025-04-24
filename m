From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.uosc: 5.6.2 -> 5.8.0
Date: Thu, 24 Apr 2025 05:04:09 +0000
Message-ID: <399816.r2789722047@nixpkgs.nixlore.dev>
In-Reply-To: <399816@nixpkgs.nixlore.dev>
References: <399816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399816#pullrequestreview-2789722047
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested locally, LGTM

```console
nix-shell -E 'with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/7ced411dd6a2ff287623b16e3ece0c1b0fdcaebe.tar.gz") {}; mpv.override { scripts = [ mpvScripts.uosc ]; }' \
 --run "mpv /path/to/some/video.mp4"
```

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
