From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.open-bar: init at unstable-2024-06-17
Date: Tue, 25 Jun 2024 00:27:56 +0000
Message-ID: <320626.c2187681216@nixpkgs.nixlore.dev>
In-Reply-To: <320626@nixpkgs.nixlore.dev>
References: <320626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320626#issuecomment-2187681216
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This technically still has one other issue that I think should be addressed before this is considered ready, that I outlined in this comment: https://github.com/neuromorph/openbar/issues/38#issuecomment-2187664398

The issue is that the files this extension generates are all created with `444` permissions, which causes the extension to not turn back on if you turn it off and try to turn it back on.

I also need to add my commit to add myself as a maintainer.
