From: "guzz46" <guzz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong path in usbimager
Date: Thu, 25 Apr 2024 18:41:45 +0000
Message-ID: <306704.c2077940974@nixpkgs.nixlore.dev>
In-Reply-To: <306704@nixpkgs.nixlore.dev>
References: <306704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306704#issuecomment-2077940974
X-GitHub-Login: guzz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works in a shell, it also works when installed system wide when you launch it from a terminal, its when you try and launch it from a menu like xfce's whiskermenu it doesn't launch, because the desktop file has Exec=/usr/bin/usbimager
