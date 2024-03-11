From: "ohAitch" <ohAitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Fix test in writing-nixos-tests.section.md
Date: Mon, 11 Mar 2024 18:55:26 +0000
Message-ID: <294902.c1989210044@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902#issuecomment-1989210044
X-GitHub-Login: ohAitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh looks like this was a [numpy change](https://numpy.org/devdocs/release/1.14.0-notes.html#many-changes-to-array-printing-disableable-with-the-new-legacy-printing-mode) actually.

Though possibly the python version indirectly affects numpy gets pulled out of nixpkgs.

Any chance _you_ have enough of a nix system up to see what the testScript version does? 🙏
