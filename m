From: "cortsf" <cortsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Thu, 20 Nov 2025 22:02:20 +0000
Message-ID: <415116.c3560241105@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3560241105
X-GitHub-Login: cortsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess so, but the other solution doesn't requires docker. Of course it will also fail at some point, requiring a manual pull.

I think we should make a package request with service options (?). And to deprecate inv-sig-helper.
