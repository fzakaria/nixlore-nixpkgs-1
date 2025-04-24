From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Thu, 24 Apr 2025 18:10:56 +0000
Message-ID: <389943.c2828486125@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943#issuecomment-2828486125
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this sums it up [1]:
>Chrome's handling of command line flags does not support duplicates.

[1] https://issues.chromium.org/issues/351867698
