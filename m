From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Sat, 22 Feb 2025 15:33:32 +0000
Message-ID: <378845.c2676264694@nixpkgs.nixlore.dev>
In-Reply-To: <378845@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2676264694
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I didn't get to this until the weekend. I added libxshm. The other libraries you mentioned are all in the extracted appimage so they... should be used by Lychee (and if those're the ones upstream has tested against...)

Hopefully this works under wayland now but I don't really have any way to test that right now.

It's entirely possible I'm the only person who does resin 3dprinting from a Nix machine, in which case there's probably not even that much point merging the PR.

If anyone wants to test, core functionality / pwma generation can be tested without a printer by importing one of the platonic solids on the left and clicking 'Export'. Which should generate a pwma file that can be opened in a tool like UVTools, but I haven't made a nix package for UVTools yet.

If you're not going to send it to a physical printer it shouldn't matter what printer you tell it you have - that just sets stuff like exposure time, distance and jerk.
