From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix relative path in code handling backup
Date: Wed, 21 Aug 2024 07:38:47 +0000
Message-ID: <335881.c2301355172@nixpkgs.nixlore.dev>
In-Reply-To: <335881@nixpkgs.nixlore.dev>
References: <335881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335881#issuecomment-2301355172
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi: I'd create a new PR taking `git cherry-pick -x COMMIT` from the one backportable commit from https://github.com/NixOS/nixpkgs/pull/331029 (I presume we don't want the version bump on stable?) and this PR.
