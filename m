From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: 1.1.1 -> 1.2.0
Date: Tue, 21 Jan 2025 10:08:34 +0000
Message-ID: <371732.c2604248518@nixpkgs.nixlore.dev>
In-Reply-To: <371732@nixpkgs.nixlore.dev>
References: <371732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371732#issuecomment-2604248518
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy @reckenrode pinging you here to ask for wisdom - I've made a wrapper for this macos App that sets an environment variable to allows us to bypass update checks.
Is there a way to also wrap the main binary - "$out/Applications/Content/MacOS/Loop" - without breaking the app?

I've tried making a wrapper of the executable but it doesn't launch, signature issue probably (?).

Any input is welcome, thanks!
