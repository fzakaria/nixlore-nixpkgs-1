From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: withPackages
Date: Thu, 04 Jan 2024 21:20:34 +0000
Message-ID: <278782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278782
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some languages like python and perl now have `withPackages` options, allowing the user to configure which version of the language should be used for their packages.
it seems like nodejs now does not offer such an option in nixpkgs, instead only `nodePackages` and `nodePackages_latest`.
would it maybe make sense to offer an equivalent there as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278782
