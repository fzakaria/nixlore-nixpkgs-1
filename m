From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Mon, 16 Oct 2023 05:07:15 +0000
Message-ID: <261137.c1763734009@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1763734009
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a long term solution to just integrate https://github.com/jeslie0/npm-lockfile-fix into `buildNpmPackage`?
