From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: fix post extract commands and prevent updates
Date: Fri, 25 Apr 2025 13:19:55 +0000
Message-ID: <401415.c2830415855@nixpkgs.nixlore.dev>
In-Reply-To: <401415@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415#issuecomment-2830415855
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw I love that the second substitution that shows an error 💯 gives me confidence that we've successfully blocked updating 😄

Yeah I've tried adding a "update via nix" message but that seemed to be too much work, but maybe hiding the version status element would bee an option.
