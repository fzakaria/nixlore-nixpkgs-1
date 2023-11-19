From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: use StateDirectory to ensure creation
Date: Sun, 19 Nov 2023 14:38:40 +0000
Message-ID: <268506.c1817874200@nixpkgs.nixlore.dev>
In-Reply-To: <268506@nixpkgs.nixlore.dev>
References: <268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268506#issuecomment-1817874200
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the clamav-daemon might want root access, but you could try `DynamicUser` and  `CAP_DAC_READ_OVERRIDE` instead.
