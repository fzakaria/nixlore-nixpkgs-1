From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating to current master malformed my nix db
Date: Mon, 01 Jul 2024 13:58:35 +0000
Message-ID: <323811.c2200232591@nixpkgs.nixlore.dev>
In-Reply-To: <323811@nixpkgs.nixlore.dev>
References: <323811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323811#issuecomment-2200232591
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon trying this again after reboot, it failed again but this time not with database errors. It's as if it gives up with IO errors mid way.

I saw something like this in the past before when my disk was having issues (since replaced). I checked smartmon and nvme and it didn't report anything but maybe it's triggering something nasty... I thought I'd mention this as a possibility in case someone frantically start searching for the problem.
