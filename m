From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: 9.6 -> 9.7
Date: Wed, 24 Apr 2024 03:45:36 +0000
Message-ID: <305816.c2073967307@nixpkgs.nixlore.dev>
In-Reply-To: <305816@nixpkgs.nixlore.dev>
References: <305816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305816#issuecomment-2073967307
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the Darwin patches are broken again. Now that https://github.com/NixOS/nixpkgs/pull/287609 is finally on master, I’ll be switching it to build with the 11.0 SDK and a 10.7 deployment target (matching upstream’s deployment target). That will let me drop the patches and clean up the Darwin build.
