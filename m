From: "Hamled" <Hamled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Wed, 17 Jul 2024 18:53:27 +0000
Message-ID: <322970.c2234024676@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2234024676
X-GitHub-Login: Hamled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should clarify, I mean that the path `/usr/libexec/xdg-desktop-portal` is itself hard-coded within the `.zoom` binary that is shipped by Zoom. I'm not sure if there are any good options for making that work without requiring users of the package to separately create a symlink, or otherwise make that path valid for the Zoom process.
