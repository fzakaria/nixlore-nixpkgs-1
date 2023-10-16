From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: add test of audited configuration
Date: Mon, 16 Oct 2023 09:07:52 +0000
Message-ID: <261356.r1679491391@nixpkgs.nixlore.dev>
In-Reply-To: <261356@nixpkgs.nixlore.dev>
References: <261356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261356#pullrequestreview-1679491391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add that as a passthru to the package? Also it would be nice to a comment telling future users what to do if the test fails, eg maybe consider changing programs.ssh.

Otherwise good idea!
