From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: bugfix - added missing glib
Date: Mon, 21 Oct 2024 09:58:12 +0000
Message-ID: <343300.c2426200194@nixpkgs.nixlore.dev>
In-Reply-To: <343300@nixpkgs.nixlore.dev>
References: <343300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343300#issuecomment-2426200194
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paumr ofborg complains about darwin because the nixos test does not work on darwin. Maybe it would be better to include `passthru.tests` only for linux? Then it will be easier to see that the package actually builds correctly on darwin.

You can do that in a follow-up PR, I don't think we need to block this PR on that.
