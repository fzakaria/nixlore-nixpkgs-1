From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Fri, 24 May 2024 18:18:36 +0000
Message-ID: <303597.c2130121108@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2130121108
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h now had time to deploy the nix.conf changes.  So here for aarch64-darwin I'd say the VM stuff works, but the test itself fails/hangs.  Does it work for you?  (ideally on the same nixpkgs commit)
- https://hydra.nixos.org/build/261163327#tabs-buildsteps
- https://hydra.nixos.org/build/261165098#tabs-buildsteps
- https://hydra.nixos.org/build/261162459#tabs-buildsteps
