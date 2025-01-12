From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/komga: introduce 'settings' option
Date: Sun, 12 Jan 2025 15:04:20 +0000
Message-ID: <345594.c2585769185@nixpkgs.nixlore.dev>
In-Reply-To: <345594@nixpkgs.nixlore.dev>
References: <345594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345594#issuecomment-2585769185
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only thing i ran into is setting `komga.settings.server.port` gave me a trace telling me i was still using `komga.port`

It's because the `openFirewall` option still uses it. Fixed here (pending review): #373211
