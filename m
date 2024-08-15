From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `xserver.autorun` to false no longer prevents a display manager from starting
Date: Thu, 15 Aug 2024 20:26:41 +0000
Message-ID: <311683.c2292177606@nixpkgs.nixlore.dev>
In-Reply-To: <311683@nixpkgs.nixlore.dev>
References: <311683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311683#issuecomment-2292177606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to close this as won't fix. If you want to prevent a Wayland display manager from starting up, please change systemd.defaultUnit
