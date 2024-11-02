From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsltng: init at 2.5.0
Date: Sat, 02 Nov 2024 13:13:59 +0000
Message-ID: <352804.c2452986741@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804#issuecomment-2452986741
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the fact that the test suite needs to download `XSpec` also going to be problematic?

No. It fails while downloading XSLT Explorer. However, Nix blocks the network at all during building, so XSpec might also fail if it is downloaded on the fly as well.
