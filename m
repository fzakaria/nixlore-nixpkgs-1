From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clamav: ensure freshclam starts first
Date: Sun, 26 Nov 2023 23:03:27 +0000
Message-ID: <270290.c1826930597@nixpkgs.nixlore.dev>
In-Reply-To: <270290@nixpkgs.nixlore.dev>
References: <270290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270290#issuecomment-1826930597
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only noticed https://github.com/NixOS/nixpkgs/issues/187992 after the fact. I think we do want to set `StateDirectory`. But then I might as well revert the `preStart` commit?
