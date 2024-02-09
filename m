From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Added a randomizedDelaySec option to ZFS autoscrub/trim timers
Date: Fri, 09 Feb 2024 15:39:35 +0000
Message-ID: <287505.c1936149783@nixpkgs.nixlore.dev>
In-Reply-To: <287505@nixpkgs.nixlore.dev>
References: <287505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287505#issuecomment-1936149783
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaulted it to `6h` (as the tasks are set to start from midnight onwards).
