From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font.
Date: Thu, 28 Dec 2023 22:16:35 +0000
Message-ID: <272334.c1871547024@nixpkgs.nixlore.dev>
In-Reply-To: <272334@nixpkgs.nixlore.dev>
References: <272334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272334#issuecomment-1871547024
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem was the exact pillow version was not correct. by updating the package it will be fixed. see pr #277425
