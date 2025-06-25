From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.14 -> 0.7.15
Date: Wed, 25 Jun 2025 18:43:17 +0000
Message-ID: <419921.c3005787722@nixpkgs.nixlore.dev>
In-Reply-To: <419921@nixpkgs.nixlore.dev>
References: <419921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419921#issuecomment-3005787722
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 alright, checking commit messages on origin/release-25.05 states that `uv: 0.7.3 -> 0.7.4` was the last commit made, and a cursory glance over the CHANGELOG for versions of `uv` since then `0.7.4` made nothing jump out, so this looks OK.
@GaetanLepage do you have an opinion on this? Should we backport the changes to the Python module as well, that switch out maturin for hatchling?
