From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: kill sound.enable and friends with fire
Date: Mon, 15 Jul 2024 14:20:24 +0000
Message-ID: <326262.c2228623181@nixpkgs.nixlore.dev>
In-Reply-To: <326262@nixpkgs.nixlore.dev>
References: <326262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326262#issuecomment-2228623181
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to be at least somewhat realistic about what we support and what options we provide. This module goes back like 15 years, which was a very different time, and just renaming it would not make people remove it from their configurations (as they should, generally), or make the actkbd mess work with modern setups.
