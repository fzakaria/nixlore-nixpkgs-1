From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer problem with hplipWithPlugin (HP Laserjet 1020)
Date: Fri, 13 Mar 2026 13:38:24 +0000
Message-ID: <277377.c4055126743@nixpkgs.nixlore.dev>
In-Reply-To: <277377@nixpkgs.nixlore.dev>
References: <277377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277377#issuecomment-4055126743
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually an error in `setupdialog.py` that is sending invalid arguments to `hp-sendfax`. How is this related to `foo2zjs`?
