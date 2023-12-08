From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable debug info
Date: Fri, 08 Dec 2023 04:00:23 +0000
Message-ID: <272009.c1846513734@nixpkgs.nixlore.dev>
In-Reply-To: <272009@nixpkgs.nixlore.dev>
References: <272009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272009#issuecomment-1846513734
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we revert this? This seems like something that only needs to be enabled by the few who need it, and that creates problems in other cases.
