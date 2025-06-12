From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Make it possible to configure using Lua
Date: Thu, 12 Jun 2025 22:46:24 +0000
Message-ID: <410308.c2968357157@nixpkgs.nixlore.dev>
In-Reply-To: <410308@nixpkgs.nixlore.dev>
References: <410308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410308#issuecomment-2968357157
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks ok while I am unsure about adding this to the "old" configure interface (though I guess it might never be deprecated at this pace). Any reason you dont want to use `wrapNeovimUnstable` for instance ? despite its name, it has been pretty stable
