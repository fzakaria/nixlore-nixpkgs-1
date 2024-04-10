From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: 2.19.3 -> 2.19.4
Date: Wed, 10 Apr 2024 11:14:35 +0000
Message-ID: <302530.c2047257334@nixpkgs.nixlore.dev>
In-Reply-To: <302530@nixpkgs.nixlore.dev>
References: <302530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302530#issuecomment-2047257334
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

!? it turns out I had the build sandbox disabled for some reason. However, either it's not being enabled correctly or the build still succeeds in the sandbox.

Given that it's broken on ofborg too though, the breakage is not a fluke.
