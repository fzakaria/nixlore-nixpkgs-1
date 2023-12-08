From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set 29 as default version and remove 28"
Date: Fri, 08 Dec 2023 15:09:59 +0000
Message-ID: <272785.c1847346634@nixpkgs.nixlore.dev>
In-Reply-To: <272785@nixpkgs.nixlore.dev>
References: <272785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272785#issuecomment-1847346634
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could introduce some low-prio variant of the trunk jobset for such cases.  It would get lower eval frequency, lower build shares (low priority), and channels wouldn't be waiting for it at all.  We already have cross-trunk with these properties, though it's a specific area.
