From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdome2: remove gdome2
Date: Sun, 29 Dec 2024 18:16:30 +0000
Message-ID: <369189.r2524989251@nixpkgs.nixlore.dev>
In-Reply-To: <369189@nixpkgs.nixlore.dev>
References: <369189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369189#pullrequestreview-2524989251
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you! Two necessary things and one suggestion:

* Please split the commits so that the `workrave` move to `by-name` is separate from the `gdome2` removal.

* Please add `gdome2 = throw "…"; # Added …` to `aliases.nix`  to explain the removal.
