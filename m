From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 15:38:55 +0000
Message-ID: <411760.r2875532011@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#pullrequestreview-2875532011
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The changes looks great to me, and the commit separation is greatly appreciated since it made the simplifications obvious.

The swath of eval failures, on the other hand, mean that no good deed is done easily. How should we handle these?
