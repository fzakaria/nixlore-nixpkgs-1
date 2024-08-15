From: "souxd" <souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odamex: missing desktop files
Date: Thu, 15 Aug 2024 18:53:17 +0000
Message-ID: <330272.c2291991062@nixpkgs.nixlore.dev>
In-Reply-To: <330272@nixpkgs.nixlore.dev>
References: <330272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330272#issuecomment-2291991062
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant info from the gentoo package:
# odalaunch crashes with 3.2. Check it before updating!
# https://github.com/odamex/odamex/issues/879
WX_GTK_VER="3.0-gtk3"
3.0 was removed from the bin cache so it might be a good idea to disable the odalaunch compilation by default
