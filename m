From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim-user-space: add bfb-install
Date: Fri, 03 Nov 2023 14:57:20 +0000
Message-ID: <261376.c1792594728@nixpkgs.nixlore.dev>
In-Reply-To: <261376@nixpkgs.nixlore.dev>
References: <261376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261376#issuecomment-1792594728
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd recommend to add an attribute like enableBfbInstall, enable it by default and make the bfb-install dependencies conditional.

@nikstur do you agree with having a switch for bfb-install? which would also make the additional dependencies optional
