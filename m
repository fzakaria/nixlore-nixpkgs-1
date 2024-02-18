From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: Use custom variable for finding portals
Date: Sun, 18 Feb 2024 06:49:56 +0000
Message-ID: <268197.c1950981741@nixpkgs.nixlore.dev>
In-Reply-To: <268197@nixpkgs.nixlore.dev>
References: <268197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268197#issuecomment-1950981741
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks this PR break `xdg-desktop-portal` test? https://hydra.nixos.org/build/250188445

```
14/28 xdg-desktop-portal:portals / test-portals-print                 ERROR            0.77s   killed by signal 6 SIGABRT
20/28 xdg-desktop-portal:portals / limited-portals-savefile           ERROR            1.16s   killed by signal 6 SIGABRT
```
