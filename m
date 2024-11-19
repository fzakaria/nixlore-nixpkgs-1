From: "gvvaughan" <gvvaughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Tue, 19 Nov 2024 18:12:03 +0000
Message-ID: <339236.c2486418683@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2486418683
X-GitHub-Login: gvvaughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping.

While I do package Roberto's lpeg distribution as a luarock, I guess you would need to ask @hishamhm (luarocks maintainer) or @leafo (luarocks.org maintainer) about technical aspects of certs with package downloading, depending on whether you are fetching with luarocks itself or otherwise interacting with luarocks.org.

EDIT: hmmm... Rereading your pasted log snippets, seems like you might have issues with www.inf.puc-rio.br itself, or with your nix install. None of us can help much with those, sorry!
