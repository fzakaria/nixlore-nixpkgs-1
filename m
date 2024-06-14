From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alsa: rename `sound.*` to `hardware.alsa.*`; explicitly conflict with PW
Date: Fri, 14 Jun 2024 15:11:41 +0000
Message-ID: <319839.c2168245371@nixpkgs.nixlore.dev>
In-Reply-To: <319839@nixpkgs.nixlore.dev>
References: <319839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319839#issuecomment-2168245371
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably just throw this module out tbh, or at least the atkbd bits need to be chopped off and put ... somewhere? I don't really know where, but it's really not the place for them.
