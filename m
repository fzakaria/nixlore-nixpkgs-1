From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unreferenced patch files
Date: Thu, 02 May 2024 12:49:09 +0000
Message-ID: <308127.c2090421066@nixpkgs.nixlore.dev>
In-Reply-To: <308127@nixpkgs.nixlore.dev>
References: <308127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308127#issuecomment-2090421066
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO there are too many false positives to make a CI check, since some packages do `patches = [ ./patches/foobar-${version}.patch ];`

It's not too bad to run a clean every once in a while. Such cleans can include deadnix fixes once the tool matures
