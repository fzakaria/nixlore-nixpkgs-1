From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Mon, 17 Mar 2025 01:34:45 +0000
Message-ID: <363609.r2688523265@nixpkgs.nixlore.dev>
In-Reply-To: <363609@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#pullrequestreview-2688523265
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

At a minimum in the current state, the overlay would need to be removed, and the fprint module/package modified to allow the libfprint package to be overridden and the appropriate options added.

Ideally the cause for the test suites should be found, and marked for future reference whether or not its even fixable

There is also the issue of maintainability that needs to be addressed but I dont see it being a hard roadblock
