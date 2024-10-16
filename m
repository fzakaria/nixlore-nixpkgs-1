From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix reference to build platform coreutils
Date: Wed, 16 Oct 2024 23:37:06 +0000
Message-ID: <348156.c2418143087@nixpkgs.nixlore.dev>
In-Reply-To: <348156@nixpkgs.nixlore.dev>
References: <348156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348156#issuecomment-2418143087
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe they use `#!/bin/false` to signify that they're not supposed to be run as scripts. Not sure why they would mark some of them executable in that case though; might be a mistake.
