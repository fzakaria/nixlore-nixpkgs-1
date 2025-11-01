From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sat, 01 Nov 2025 19:23:16 +0000
Message-ID: <377643.c3476704678@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#issuecomment-3476704678
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So a better version forward would be 1-unstable or smh.

No. Our documentation says "latest upstream version preceding that commit", followed by unstable and date, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning. This is how package trackers such as https://repology.org consume our data. Breaking with this pattern is wrong and bad. `1.2.2` -> `0-...` would be considered a *downgrade* by our versioning logic, which this is not. I *will* block anything that does not fulfill those requirements.

> I believe we should patch the nix derivation to apply a cmake minimum version

This is being done in this PR? I am confused what you are implying, other than "yes, do these changes"

> There is a bug report upstream: https://github.com/LMMS/lmms/issues/7822 and a reference to a PR on upstream's upstream... https://github.com/lukas-w/qt5-x11embed/pull/7

Thank you for the extra context!
