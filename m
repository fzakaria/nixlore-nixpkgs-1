From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Brother MFC-J4335DW driver
Date: Tue, 01 Apr 2025 19:15:27 +0000
Message-ID: <395055.c2770451898@nixpkgs.nixlore.dev>
In-Reply-To: <395055@nixpkgs.nixlore.dev>
References: <395055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395055#issuecomment-2770451898
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some experience with nix packaging, the issue that I'm running into is that the cupswrapper package requires source code that does not seem to be released for this printer. In the PR by @6543, the source is `https://download.brother.com/welcome/dlf102044/mfcj880dw_cupswrapper_GPL_source_${version}.tar.gz`, but AFAICT no equivalent exists for this model :/
