From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: migrate to pkgs/by-name
Date: Fri, 06 Dec 2024 14:57:46 +0000
Message-ID: <359552.c2523433938@nixpkgs.nixlore.dev>
In-Reply-To: <359552@nixpkgs.nixlore.dev>
References: <359552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359552#issuecomment-2523433938
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, this is a non-trivial move. This is why I only made changes that didn't cause any rebuilds, to ensure correctness.
I think we won't lose too much in the history, since there weren't a lot of updates
