From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (`citrix-workspace`) `selfservice` requests `glib-networking`
Date: Thu, 13 Jun 2024 08:54:21 +0000
Message-ID: <319360.c2165042456@nixpkgs.nixlore.dev>
In-Reply-To: <319360@nixpkgs.nixlore.dev>
References: <319360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319360#issuecomment-2165042456
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm that's weird because glib-networking already is a runtime dependency. Could you run strace (or attach the log) to identify the *.so file which it fails to find?
