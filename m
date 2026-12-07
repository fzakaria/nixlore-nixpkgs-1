From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Mon, 07 Dec 2026 13:57:09 +0000
Message-ID: <595331.c7484280708@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7484280708
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207135709.afCnG2K-ZTqtRGY-4Q-rgz5ralRTVfuQ21Iwg0Bcwn0@z>

> > this part, the `codesign` binary provided by nixpkgs's `darwin.sigtool` does not implement the `--display` flag
> 
> Does this work? https://github.com/ilya-fedin/tdesktop/commit/2076fb3173ca7727f5394338827fdfca3c034790.patch

Likely, but for packaged application is the hash verification still useful? It is disabled on linux, so I've added a patch also disabling that on darwin: https://github.com/NixOS/nixpkgs/pull/595331/commits/43dc236683000957d9e0834915aaefe4ed2adc98
