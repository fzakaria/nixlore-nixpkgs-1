From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sat, 01 Nov 2025 19:35:10 +0000
Message-ID: <377643.c3476735459@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#issuecomment-3476735459
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. Our documentation says "latest upstream version preceding that commit", followed by unstable and date, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning. This is how package trackers such as https://repology.org consume our data. Breaking with this pattern is wrong and bad. `1.2.2` -> `0-...` would be considered a _downgrade_ by our versioning logic, which this is not. I _will_ block anything that does not fulfill those requirements.

Thanks for the information, I didn't know there was a ruling about that.

> > I believe we should patch the nix derivation to apply a cmake minimum version
> 
> This is being done in this PR? I am confused what you are implying, other than "yes, do these changes"

Yes, the fix is being pulled through LMMS master branch. They already updated their version of qt5-x11embedded, so it seems everything will be alright. I'll have to wait for this current PR to be merged. Lmms on nixpkgs-unstable is broken right now...

> Thank you for the extra context!

You're welcome and I thank you for all your contributions for Nix!
