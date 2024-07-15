From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 09:01:32 +0000
Message-ID: <327311.c2228016436@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228016436
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-sun-will-rise-tomorrow Thanks for the input and for looking it up!

I'd say in the meantime we could just add a check if you're on darwin and then spit out a better error message. Would that work? Or make the option not usable if you're building it for a darwin system. Is that possible? Still getting the hang of things and especially all the built-in nix functions and stuff
