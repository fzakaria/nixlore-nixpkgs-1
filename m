From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `libdevil` on `x86_64-darwin`
Date: Mon, 06 May 2024 18:09:37 +0000
Message-ID: <309078.c2096625197@nixpkgs.nixlore.dev>
In-Reply-To: <309078@nixpkgs.nixlore.dev>
References: <309078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309078#issuecomment-2096625197
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I'm pretty sure this is _not_ a dependency of `jellyfin`: I just built the latter locally on Darwin and its dependency tree does not include `libdevil`.
