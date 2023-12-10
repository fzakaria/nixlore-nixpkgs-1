From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Sun, 10 Dec 2023 15:45:38 +0000
Message-ID: <268618.c1849000406@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1849000406
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave @andresilva's branch a try. Had to reboot so the v4lloopback kernel module got loaded again, but now it shows up and works in Google Meet (in Chromium) :tada: X1 Carbon Gen 11 too.

I noticed it does not work in the new GNOME Camera app ("Could not play camera stream"), but I'm not sure if it worked in previous versions either.

I propose we push @andresilva's commits into this PR, so it'll become more accessible for others to test against.
