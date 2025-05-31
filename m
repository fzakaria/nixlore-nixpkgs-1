From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] haskellPackages.selda-sqlite: unbreak
Date: Sat, 31 May 2025 13:30:08 +0000
Message-ID: <412515.c2925186877@nixpkgs.nixlore.dev>
In-Reply-To: <412515@nixpkgs.nixlore.dev>
References: <412515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412515#issuecomment-2925186877
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually... this seems like a regression. selda-json builds fine on release-25.05 right now. I'm confused why, because I assumed it to be broken because selda-sqlite is broken. But that's not the case.

Ah, I see. I've backported the fix from haskell-updates where selda-json is broken and I didn't even know it was ok in release-25.05.
