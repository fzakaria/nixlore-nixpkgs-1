From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Avoid remote mypy executions
Date: Mon, 23 Oct 2023 06:30:17 +0000
Message-ID: <261640.c1774515552@nixpkgs.nixlore.dev>
In-Reply-To: <261640@nixpkgs.nixlore.dev>
References: <261640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261640#issuecomment-1774515552
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should note that `*Local` also skips attempt to substitute the result (e.g. from cache.nixos.org).  And that having mypy present could be considered a nontrivial cost by someone.

I don't really know the stuff around systemd-boot, but I feel more like reverting than fixing the test.
