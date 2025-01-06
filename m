From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Mon, 06 Jan 2025 10:55:44 +0000
Message-ID: <371242.c2572865981@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2572865981
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I'm wrong, but isn't x86_64-darwin dying out anyways?

The last Mac models with Intel CPUs were released in 2020 (running on 10th gen Intel CPUs), about half a year before the release of the M1. 
macOS 17 (scheduled for end of 2026) is rumored to be the first macOS without Intel support, in which case, considering the current scheme of macOS versions we support, nixpkgs would likely  support x86_64-darwin until end of 2032.

Edit: of course it's _possible_ Rosetta will die before that, in which case nixpkgs might have to sunset x86_64-darwin support sooner than that as the builders rely on Rosetta
