From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evremap: Only supports keys with fully alphabetic names
Date: Mon, 10 Mar 2025 14:31:29 +0000
Message-ID: <387975.c2710802500@nixpkgs.nixlore.dev>
In-Reply-To: <387975@nixpkgs.nixlore.dev>
References: <387975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387975#issuecomment-2710802500
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this wasn't resolved on unstable, the PR only adds `BTN` as a prefix.
The original issue you reported is still not correctly addressed.

A new PR is needed, then you can request a backport of the commits that are both in the PR you tagged + the new PR.
