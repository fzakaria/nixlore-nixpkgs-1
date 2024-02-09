From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Added a randomizedDelaySec option to ZFS autoscrub/trim timers
Date: Fri, 09 Feb 2024 15:28:15 +0000
Message-ID: <287505.r1872659856@nixpkgs.nixlore.dev>
In-Reply-To: <287505@nixpkgs.nixlore.dev>
References: <287505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287505#pullrequestreview-1872659856
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please set a reasonable default "by default", `0` is indeed a bad idea.
