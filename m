From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkKdeDerivation: set the expected UTF-8 locale
Date: Tue, 05 Mar 2024 22:26:59 +0000
Message-ID: <293507.c1979741845@nixpkgs.nixlore.dev>
In-Reply-To: <293507@nixpkgs.nixlore.dev>
References: <293507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293507#issuecomment-1979741845
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it here's an incremental improvement and easier to test.
I'd also be fine with adding it for all Qt6 builds.

Could add a comment noting this can go away once the default is fixed more generally.
