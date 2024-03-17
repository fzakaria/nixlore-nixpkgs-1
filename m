From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nimdow: module updates
Date: Sun, 17 Mar 2024 15:25:48 +0000
Message-ID: <296479.c2002508578@nixpkgs.nixlore.dev>
In-Reply-To: <296479@nixpkgs.nixlore.dev>
References: <296479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296479#issuecomment-2002508578
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good!
> 
> Could you add a `passthru.tests` reference to `nixosTests.nimdow` in the `nimdow` derivation? In that way, ofborg and other tools would run these tests for new updates.

Yeah, I already had that in progress, just wasn't sure if I should add it to this PR or separately. Added it here now.
