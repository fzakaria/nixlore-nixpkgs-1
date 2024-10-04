From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ell: 0.68 -> 0.69, iwd: 2.20 -> 2.22
Date: Fri, 04 Oct 2024 17:36:46 +0000
Message-ID: <343542.c2394234749@nixpkgs.nixlore.dev>
In-Reply-To: <343542@nixpkgs.nixlore.dev>
References: <343542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343542#issuecomment-2394234749
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `iwd` almost always bumps `ell` requirement before the release: https://git.kernel.org/pub/scm/network/wireless/iwd.git/commit/?id=4f2bf0b0a64cada7c602235bb4b127b56cc0861f
