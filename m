From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixoS fails to boot at stage 1
Date: Thu, 18 Apr 2024 21:08:02 +0000
Message-ID: <305136.c2065327348@nixpkgs.nixlore.dev>
In-Reply-To: <305136@nixpkgs.nixlore.dev>
References: <305136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305136#issuecomment-2065327348
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is in an emulated environment, It might be that your rootfs disk has changed, so the provided uuid in your configuration.nix is no longer valid.
