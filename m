From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alsa: rename `sound.*` to `hardware.alsa.*`; explicitly conflict with PW
Date: Thu, 20 Jun 2024 19:57:51 +0000
Message-ID: <319839.c2181436849@nixpkgs.nixlore.dev>
In-Reply-To: <319839@nixpkgs.nixlore.dev>
References: <319839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319839#issuecomment-2181436849
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sound.mediaKeys` needs to move to `services` or somewhere around there, or possibly go away entirely. The rest of this should go under `hardware.alsa-save` or something similar, but not `hardware.alsa`, because it does not actually enable ALSA, it only enables a specific quirk workaround.
