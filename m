From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access plain text/HTML email body composers in Evolution
Date: Mon, 22 Jul 2024 23:18:39 +0000
Message-ID: <291094.c2243969781@nixpkgs.nixlore.dev>
In-Reply-To: <291094@nixpkgs.nixlore.dev>
References: <291094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291094#issuecomment-2243969781
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm bisecting with `$(nix-build -A evolution --no-out-link)/bin/evolution`, but it's taking absolutely forever. Is there any way to disable tests globally?
