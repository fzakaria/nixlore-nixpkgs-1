From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Re-upgrade erofs-utils to 1.8
Date: Wed, 21 Aug 2024 05:43:41 +0000
Message-ID: <335929.c2301177384@nixpkgs.nixlore.dev>
In-Reply-To: <335929@nixpkgs.nixlore.dev>
References: <335929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335929#issuecomment-2301177384
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm...looks like the failure on aarch64-linux is the same sort of timeout that caused the revert in the first place...unsure of why this would happen on aarch64 only
