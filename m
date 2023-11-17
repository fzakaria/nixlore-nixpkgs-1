From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python 3.12 enablement
Date: Fri, 17 Nov 2023 05:47:56 +0000
Message-ID: <264037.c1815783669@nixpkgs.nixlore.dev>
In-Reply-To: <264037@nixpkgs.nixlore.dev>
References: <264037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264037#issuecomment-1815783669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, they *vendored and entire copy of meson*?

Sadly, this broke cross compilation.  `mesonEmulatorHook` does not seem to help.  :sob:
