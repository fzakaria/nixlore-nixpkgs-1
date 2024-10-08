From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: should `system.autoUpgrade` still exist?
Date: Tue, 08 Oct 2024 20:20:37 +0000
Message-ID: <343996.c2400748565@nixpkgs.nixlore.dev>
In-Reply-To: <343996@nixpkgs.nixlore.dev>
References: <343996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343996#issuecomment-2400748565
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You raise a fair point, though I do genuinely still think an option like this shouldn't exist. I imagine the overwhelming majority of NixOS users do not use this option.

Furthermore, given https://github.com/NixOS/nixpkgs/issues/347315, it's fairly evident that this module is not tested for actual "functionality". Who knows when and how long it's been broken, maybe its a user-specific issue, the point is that I don't believe it is given enough attention to warrant keeping it around. If users want to setup automatic upgrades, they should prefer setting up imperative services or timers, and not a module within nixpkgs!
