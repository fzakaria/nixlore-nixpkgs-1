From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LycheeSlicer: 7.3.2 -> 7.4.0
Date: Mon, 14 Jul 2025 14:27:50 +0000
Message-ID: <423774.c3069821485@nixpkgs.nixlore.dev>
In-Reply-To: <423774@nixpkgs.nixlore.dev>
References: <423774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423774#issuecomment-3069821485
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I went to test this I realised the previous change from buildInputs to   extraLibraries (https://github.com/NixOS/nixpkgs/pull/421025#event-18463450432) actually broke this on my system/X11

That said, I was able to test this specific change and it's fine but I guess it needs rework to still run on X11. But I'm worried if I change it to work on my machine again, it'll break on Wayland for other people :s

If I open a PR for that change, would anyone be willing to test it under wayland for me?
