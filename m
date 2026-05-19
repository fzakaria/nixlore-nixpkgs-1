From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Tue, 19 May 2026 12:45:52 +0000
Message-ID: <506343.c4487857865@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#issuecomment-4487857865
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519124552.hBFjMo4X0x2HET6eteDFj87Zey4eYzkrH7SNpAry8mI@z>

On the latest change related to hardcoded secrets and systemd, although technically correct to rely on systemd, the usefulness is limited because the harcoded secret module is only intended to be used in tests, which can probably all be written acceptably using the system activation script.
