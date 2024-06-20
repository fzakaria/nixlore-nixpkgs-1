From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alsa: rename `sound.*` to `hardware.alsa.*`; explicitly conflict with PW
Date: Thu, 20 Jun 2024 19:27:26 +0000
Message-ID: <319839.c2181383964@nixpkgs.nixlore.dev>
In-Reply-To: <319839@nixpkgs.nixlore.dev>
References: <319839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319839#issuecomment-2181383964
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarity, which of the following would you suggest?

* All `sound.*` options are removed
* All `sound.mediaKeys.*` options are removed
* The media keys options are moved out of the ALSA option hierarchy (`hardware.alsa.*`)
* The media keys options are kept in the ALSA option hierarchy, but simply physically placed in a separate module
