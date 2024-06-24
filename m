From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZeroTier One: ERROR: unable to parse local.conf (root element is not a JSON object)
Date: Mon, 24 Jun 2024 19:13:15 +0000
Message-ID: <322083.c2187236224@nixpkgs.nixlore.dev>
In-Reply-To: <322083@nixpkgs.nixlore.dev>
References: <322083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322083#issuecomment-2187236224
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fix: https://github.com/NixOS/nixpkgs/pull/321984
(still have to manually remove the `local.conf` symlink from `/var/lib/zerotier-one` though)
