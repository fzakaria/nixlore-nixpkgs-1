From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: fix python api feature
Date: Thu, 02 May 2024 20:42:17 +0000
Message-ID: <307435.c2091519585@nixpkgs.nixlore.dev>
In-Reply-To: <307435@nixpkgs.nixlore.dev>
References: <307435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307435#issuecomment-2091519585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm technically it is a new feature added to the package, so it's not a classic PR to backport to the stable channels. I think though it won't hurt anyone, especially if we are a few weeks before the branch off of the next release.

What I'm not sure I understood, was what do you mean by:

> the respective channels, that support the current UHD 4.6?
