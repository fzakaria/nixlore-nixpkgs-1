From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.image-nvim: correct magick dependency
Date: Tue, 16 Jan 2024 19:32:46 +0000
Message-ID: <279564.c1894384923@nixpkgs.nixlore.dev>
In-Reply-To: <279564@nixpkgs.nixlore.dev>
References: <279564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279564#issuecomment-1894384923
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this automatically created packages has never worked because it depends on luaPackages.magick which is broken (only luajitPackages.magick works).

this is the part I dont get. It should depend on whatever lua neovim is using, by default luajit. 

Also if we dont test this, it's bound to happen again. The current fix makes no sense, we pull luajitPackages even when using lua5.3 ?
