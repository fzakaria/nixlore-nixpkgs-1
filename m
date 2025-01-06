From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Mon, 06 Jan 2025 18:54:03 +0000
Message-ID: <371242.c2573716438@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2573716438
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think that’s fine in the absence of someone who feels like digging into the details. I’m guessing they might pass on native machines, but Hydra doesn’t have any native `x86_64-darwin`. `aarch64-darwin` tests are probably achieving reasonable coverage for `x86_64-darwin` too.

Sorry for the lengthy digression about the state of the platform 😅
