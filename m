From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Wed, 18 Jun 2025 11:48:14 +0000
Message-ID: <409766.c2983872819@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2983872819
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, a "live build log" already happens right there in the terminal, not sure what the added benefit would be to also see it show up in the browser...

Hm no, it doesn't show output of `nix-build -v`, does it? Only *that* it fired off a build. The idea of a build log would be to have an idea where it is in the overall process, including evaluation.
