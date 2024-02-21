From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add meta.pkgConfigModules to gtk4 and dependencies
Date: Wed, 21 Feb 2024 15:46:34 +0000
Message-ID: <290448.r1893574047@nixpkgs.nixlore.dev>
In-Reply-To: <290448@nixpkgs.nixlore.dev>
References: <290448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290448#pullrequestreview-1893574047
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

from reading the ofborg automated checks on the meta.changelog attribute there is a reference to src which given that rec was removed should refer to finalAttrs.src https://github.com/NixOS/nixpkgs/blob/1454e6ff9a743ac6df84e810e060f7c25c67038b/pkgs/development/libraries/libadwaita/default.nix#L118
