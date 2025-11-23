From: "Pierre-Thibault" <Pierre-Thibault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/starship: doesn't put binary in PATH
Date: Sun, 23 Nov 2025 14:23:09 +0000
Message-ID: <380540.c3568011636@nixpkgs.nixlore.dev>
In-Reply-To: <380540@nixpkgs.nixlore.dev>
References: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540#issuecomment-3568011636
X-GitHub-Login: Pierre-Thibault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that the behaviour described by @awebeer256 is still present in https://channels.nixos.org/nixos-25.05. Enabling starship does not add it to the PATH. Adding the package itself does add starship to the PATH.
