From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build on aarch64-darwin
Date: Thu, 27 Jun 2024 21:37:54 +0000
Message-ID: <322988.c2195703684@nixpkgs.nixlore.dev>
In-Reply-To: <322988@nixpkgs.nixlore.dev>
References: <322988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322988#issuecomment-2195703684
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed there
```
292/341 glib:gio / gsocketclient-slow                                          ERROR             1.73s   killed by signal 6 SIGABRT
```
but probably just an overloaded builder?
