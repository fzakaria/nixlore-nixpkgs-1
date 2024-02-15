From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Thu, 15 Feb 2024 19:53:23 +0000
Message-ID: <288841.c1947166327@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1947166327
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All new packages must go to by-name. I'm not sure what you mean by "generic builder" or how that is supposed to influence that policy.

I made an `mkGeneric` build helper which factors out the common logic between the two packages into one place. I am not sure how this could be achieved from inside `pkgs/by-name`. It might be possible by adding the common logic to `pkgs/build-support`
