From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] lmstudio: 0.3.16.8 -> 0.3.17.11
Date: Sun, 29 Jun 2025 09:46:47 +0000
Message-ID: <420947.c3016494407@nixpkgs.nixlore.dev>
In-Reply-To: <420947@nixpkgs.nixlore.dev>
References: <420947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420947#issuecomment-3016494407
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea what's up with that CI failure...

```
       >        error: undefined variable 'fetchFromGitLab'
       >        at /nix/store/l1s95mvrq9ngkrxbjqblvbgqs4y1m9fp-source/pkgs/by-name/li/linux-firmware/package.nix:27:9:
       >            26|
       >            27|   src = fetchFromGitLab {
       >              |         ^
       >            28|     owner = "kernel-firmware";
```
