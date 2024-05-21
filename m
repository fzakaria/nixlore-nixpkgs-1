From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus containers nor VMs have networking
Date: Tue, 21 May 2024 11:58:16 +0000
Message-ID: <312229.c2122470342@nixpkgs.nixlore.dev>
In-Reply-To: <312229@nixpkgs.nixlore.dev>
References: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229#issuecomment-2122470342
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, glad you got it working.

Init or preseed are required to configure a network. The firewall does need to be open too, but we can't assume the interface will actually be `incusbr0` in all cases so it is a manual addition to your config.
