From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `shell_interact` issue collection
Date: Wed, 03 Jul 2024 14:40:19 +0000
Message-ID: <320919.c2206346721@nixpkgs.nixlore.dev>
In-Reply-To: <320919@nixpkgs.nixlore.dev>
References: <320919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320919#issuecomment-2206346721
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to build `.driverInteractive`, then run that. It'll give you an interactive QEMU window, where you can just switch to a serial console and get a real shell.
