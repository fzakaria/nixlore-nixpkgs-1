From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: 256.6 -> 256.7"
Date: Mon, 11 Nov 2024 21:58:57 +0000
Message-ID: <355284.c2469138637@nixpkgs.nixlore.dev>
In-Reply-To: <355284@nixpkgs.nixlore.dev>
References: <355284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355284#issuecomment-2469138637
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, we absolutely are not going to rollback the entire systemd version when it's only been observed as an issue on one platform. I'd be fine with shipping a revert of the offending patch (we already do that for one other issue), but rolling back systemd entirely is way too extreme of a solution.
