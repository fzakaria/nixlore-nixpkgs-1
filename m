From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pflotran: fix parmetis support
Date: Mon, 10 Mar 2025 14:50:28 +0000
Message-ID: <388707.c2710862702@nixpkgs.nixlore.dev>
In-Reply-To: <388707@nixpkgs.nixlore.dev>
References: <388707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388707#issuecomment-2710862702
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I agree that it would look a little bit nicer, syntax-wise. But then again, it already is via `overrideAttrs`. And consequently, I think there is not _really_ a need to duplicate this functionality with a different syntax, isn't it?
