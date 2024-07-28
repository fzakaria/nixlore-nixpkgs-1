From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sun, 28 Jul 2024 05:35:03 +0000
Message-ID: <330303.c2254350468@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2254350468
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the `fonts.hexpluglib` and `ui.hexpluglib` and they are installed, but are under plugins instead with the `*.hexplug` files.
They get loaded correctly too (removing them break basic functionality). So we don't need to worry about those two.

On the other hand `nodes` doesn't seem to be generated at all during build, so that's going to be interesting.
