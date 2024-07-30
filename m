From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 30 Jul 2024 19:54:35 +0000
Message-ID: <329450.rc1697503254@nixpkgs.nixlore.dev>
In-Reply-To: <329450.rc1697199417@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev> <329450.rc1697199417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#discussion_r1697503254
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh

@Kiskae I like where this is going. I had a similar approach some time ago, but didn't have time to finish. I pushed the changes here https://github.com/baracoder/nixpkgs/commit/5fcda66c6b0bdcc237d9de889c1a996f4020568d, in case there is something useful.  It builds but something was not quite working yet.
