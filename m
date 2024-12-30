From: "umbra" <umbra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Creating new containers/vms blocked by apparmor
Date: Mon, 30 Dec 2024 17:30:00 +0000
Message-ID: <350012.c2565744903@nixpkgs.nixlore.dev>
In-Reply-To: <350012@nixpkgs.nixlore.dev>
References: <350012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350012#issuecomment-2565744903
X-GitHub-Login: umbra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling apparmor, creating the container, then re-enabling apparmor is a (brute force, totally stupid) work around.

The above should be (sic by Stéphane Graber):

`/nix/store/*/lib/*so* mr,`

However, I could not figure out how to install that as a profile on NixOS.
