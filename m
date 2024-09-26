From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxpaint: add mainProgram and use finalAttrs
Date: Thu, 26 Sep 2024 20:09:22 +0000
Message-ID: <343734.c2377841053@nixpkgs.nixlore.dev>
In-Reply-To: <343734@nixpkgs.nixlore.dev>
References: <343734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343734#issuecomment-2377841053
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


It's slightly misleading, correct, but splitting up the commits seems a little excessive. I have a hard time imagining a scenario, where we would want to revert only one of the changes. They only affect things at build-time, so any issues would appear then.
