From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openssh:_9.7p1_->_9.8p1_(fixes_CVE-2024-6387_?= =?utf-8?q?=E2=80=9CregreSSHion=E2=80=9D_RCE)?=
Date: Mon, 01 Jul 2024 10:08:08 +0000
Message-ID: <323753.c2199748065@nixpkgs.nixlore.dev>
In-Reply-To: <323753@nixpkgs.nixlore.dev>
References: <323753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323753#issuecomment-2199748065
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From @LeSuisse [on Matrix](https://matrix.to/#/!NBBFPbiuttRgTqbrcY:nixos.org/$uDYHeE8EcdVjDiEPV41e2owC9zL-WhFoHD2Ths24eLo?via=nixos.org&via=matrix.org&via=nixos.dev):

> Going through the Qualys advisory they exploit via the DSA key parsing code which we disabled in April 
> It should give us some time until someone exploit it via another route

Note that this only applies to the currently‐known practical exploit, which has only been demonstrated on 32‐bit Linux, not the underlying bug; it’s entirely likely that someone will come up with a more effective exploit that works on x86-64 and might use a different route of exploitation soon. Please update your server as soon as [this PR hits your channel](https://nixpk.gs/pr-tracker.html?pr=323753) (or [the stable backport](https://nixpk.gs/pr-tracker.html?pr=323761)), consider switching over to a `-small` channel if you can, and definitely upgrade to 24.05 ASAP if you’re not on it yet!
