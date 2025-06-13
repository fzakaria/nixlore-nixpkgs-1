From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: fix some theming issues
Date: Fri, 13 Jun 2025 09:13:47 +0000
Message-ID: <416174.c2969663766@nixpkgs.nixlore.dev>
In-Reply-To: <416174@nixpkgs.nixlore.dev>
References: <416174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416174#issuecomment-2969663766
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The icon of the desktop entry still works as before on my setup, but I haven't tested with an icon theme

If a theme has an icon for cisco packet tracer it will be used if not it will fall back to included icon, before it was always the included icon and never the one provided by the users theme.
