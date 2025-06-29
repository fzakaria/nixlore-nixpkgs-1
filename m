From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 15:16:56 +0000
Message-ID: <420923.c3016780467@nixpkgs.nixlore.dev>
In-Reply-To: <420923@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#issuecomment-3016780467
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can probably shave off 13 MiB more if we yeet modemmanager, though `networking.modemmanager = lib.mkForce false` failed at doing that.

There's also `networking.networkmanager.enableDefaultPlugins`
