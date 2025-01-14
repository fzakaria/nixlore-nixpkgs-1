From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: 0.9.15 -> 0.9.16
Date: Tue, 14 Jan 2025 18:48:31 +0000
Message-ID: <373059.c2590857809@nixpkgs.nixlore.dev>
In-Reply-To: <373059@nixpkgs.nixlore.dev>
References: <373059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373059#issuecomment-2590857809
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You checked the boxes for "have built on xxx-darwin", too. Does that mean it runs on MacOS as well?

Currently you have this `platforms = lib.platforms.linux;` and we have no darwin rebuilds (as you can see from CI / labels). So if we could enable darwin, that would be great.
