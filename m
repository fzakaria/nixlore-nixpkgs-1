From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: revert defaults to openpgp in 2.4 branch
Date: Fri, 29 Dec 2023 14:33:40 +0000
Message-ID: <262928.c1872134576@nixpkgs.nixlore.dev>
In-Reply-To: <262928@nixpkgs.nixlore.dev>
References: <262928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262928#issuecomment-1872134576
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, this patch is at this point in Arch, Fedora, Alpine, and Void (Debian doesn't have 2.4 at all yet). We should follow suit.

@mweinelt I think we should considering merging this, so new keys are compatible.

Due to the mass rebuilds, this needs to be targeted to staging though.
