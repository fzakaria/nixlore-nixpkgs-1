From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move 86box to by-name
Date: Sun, 23 Mar 2025 23:52:55 +0000
Message-ID: <392543.r2708870065@nixpkgs.nixlore.dev>
In-Reply-To: <392543@nixpkgs.nixlore.dev>
References: <392543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392543#pullrequestreview-2708870065
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A `package.nix` file in the respective by-name folder automatically creates the package, an entry in `all-packages.nix` is no longer needed then. Since you named the folder `_86box` (with a small case b) this would end up creating a new package with that name. I believe you could instead rename the folder to `_86Box` and remove the line you changed in `all-packages.nix`.
