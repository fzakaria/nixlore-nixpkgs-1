From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openems: unstable-2020-02-15 -> 0.0.36
Date: Sun, 03 Dec 2023 23:57:28 +0000
Message-ID: <266961.c1837646225@nixpkgs.nixlore.dev>
In-Reply-To: <266961@nixpkgs.nixlore.dev>
References: <266961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266961#issuecomment-1837646225
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266961` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- appcsxcad
- csxcad
- libsForQt5.qcsxcad (plasma5Packages.qcsxcad)
- libsForQt5.qcsxcad.dev (plasma5Packages.qcsxcad.dev)
- openems
- python310Packages.python-csxcad
- python310Packages.python-csxcad.dist
- python310Packages.python-openems
- python310Packages.python-openems.dist
- python311Packages.python-csxcad
- python311Packages.python-csxcad.dist
- python311Packages.python-openems
- python311Packages.python-openems.dist

LGTM, but ofborg doesn't pick up the change

Please reword the commit titles to the following: (note the spaces and colons)
```
openems: unstable-2020-02-15 -> v0.0.36
csxcad: unstable-2022-05-18 -> v0.6.3
python3Packages.python-csxcad: unstable-2022-05-18 -> v0.6.3
python3Packages.python-openems: unstable-2020-02-15 -> v0.0.36
```
