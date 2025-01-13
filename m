From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: change `pathInStore` to allow leading period
Date: Mon, 13 Jan 2025 18:54:21 +0000
Message-ID: <373285.c2587946279@nixpkgs.nixlore.dev>
In-Reply-To: <373285@nixpkgs.nixlore.dev>
References: <373285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373285#issuecomment-2587946279
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I'm just realising, the PR isn't changing whether a `.` is after `/nix/store/<hash>-`, but rather whether it's allowed after `/nix/store/`, as can be seen from the test that had to be changed, and that seems wrong. `types.pathInStore` doesn't look like it ever disallowed the paths that are newly allowed in Nix, so I don't think any change is necessary.
