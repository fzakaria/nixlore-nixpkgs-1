From: "johanneskastl" <johanneskastl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vagrant
Date: Fri, 29 Nov 2024 16:16:59 +0000
Message-ID: <348938.c2508102152@nixpkgs.nixlore.dev>
In-Reply-To: <348938@nixpkgs.nixlore.dev>
References: <348938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348938#issuecomment-2508102152
X-GitHub-Login: johanneskastl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround (if you don’t need libvirt support): `vagrant.override { withLibvirt = false; }` still works.

Sorry for the newbie question, but how would I use this override in a home-manager file?
