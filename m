From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-unwrapped: 1.0.0.81 -> 1.0.0.82
Date: Mon, 27 Jan 2025 11:57:10 +0000
Message-ID: <377239.c2615563163@nixpkgs.nixlore.dev>
In-Reply-To: <377239@nixpkgs.nixlore.dev>
References: <377239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377239#issuecomment-2615563163
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my machines failed to rebootstrap Steam, complaining about `bootstrap.tar.xz` being read-only. Removing the existing bootstrap tarball fixed it. I'm not sure if this is something specific to my setup, or something we should fix in the bootstrap scripts.
