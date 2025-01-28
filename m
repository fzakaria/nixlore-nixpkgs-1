From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: repeatable treewides
Date: Tue, 28 Jan 2025 09:10:23 +0000
Message-ID: <346453.c2618374926@nixpkgs.nixlore.dev>
In-Reply-To: <346453@nixpkgs.nixlore.dev>
References: <346453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346453#issuecomment-2618374926
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#363585](https://github.com/NixOS/nixpkgs/pull/363585) needs to be repeated on some schedule (c.f. [#373945](https://github.com/NixOS/nixpkgs/pull/373945))

This strikes me more as a dep-bump _chore_ than treewide janitor work. 

Interestingly in this particular case it is not really needed on a regular schedule but rather it should preferably only be triggered whenever for example `nixfmt` or `nixpkgs-review` are bumped. Should we create a separate chore-tracking issue, or is this rather a job for automatic GHA actions like the periodic merges from master to staging-next?
