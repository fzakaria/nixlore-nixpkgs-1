From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package readd request: Logseq
Date: Wed, 12 Mar 2025 11:23:54 +0000
Message-ID: <389011.c2717548578@nixpkgs.nixlore.dev>
In-Reply-To: <389011@nixpkgs.nixlore.dev>
References: <389011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389011#issuecomment-2717548578
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into it as well. It looks fairly simple at first glance: just clone, `yarn install`, `cd static`, `yarn install`, `cd ..`, `yarn release-electron`.

But as usual the build script downloads stuff of their own. I am new to nixpkgs so I don't know how to work around this...
