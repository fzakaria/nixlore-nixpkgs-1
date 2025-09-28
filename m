From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Sun, 28 Sep 2025 13:54:31 +0000
Message-ID: <415884.c3343453654@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3343453654
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to draft since bazaar >=0.5 requires `glycin-2`, which probably
warrants a new package. Currently looking how to monkeypatch the existing
packages to work with the new build process of glycin, but that probably
doesn't hold up for just `bazaar`.
