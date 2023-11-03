From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim-user-space: add bfb-install
Date: Fri, 03 Nov 2023 13:58:37 +0000
Message-ID: <261376.c1792487714@nixpkgs.nixlore.dev>
In-Reply-To: <261376@nixpkgs.nixlore.dev>
References: <261376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261376#issuecomment-1792487714
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend to add an attribute like enableBfbInstall, enable it by default and make the bfb-install dependencies conditional.
