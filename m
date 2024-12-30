From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 19:14:35 +0000
Message-ID: <369421.c2565831866@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2565831866
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see! Thank you for explaining; since this doesn't alter `packagesFromDirectoryRecursive`'s current behaviour, feel free to disregard my concerns.

Thanks for clarifying your concerns.  :heart: 

*This draft PR* does alter the behaviour, but only in that attrsets corresponding to directories are tagged with `lib.recurseIntoAttrs` so various tools can find the derivations they contain.
