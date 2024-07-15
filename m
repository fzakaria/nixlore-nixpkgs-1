From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: kill sound.enable and friends with fire
Date: Mon, 15 Jul 2024 14:03:10 +0000
Message-ID: <326262.c2228584441@nixpkgs.nixlore.dev>
In-Reply-To: <326262@nixpkgs.nixlore.dev>
References: <326262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326262#issuecomment-2228584441
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not happy about this change: why did you have to completely remove the module? A simple rename to "hardware.alsa" would have been enough to clear any possible confusion. The migration instructions are basically "you can reimplement it in your own configuration". By this logic NixOS could just drop every niche module, afterall you can just do it yourself, no?

Also, you removed alsa-utils from the environment, which is another undocumented breaking change.
