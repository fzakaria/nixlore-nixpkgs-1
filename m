From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: check paths in pathWith with hasStorePathPrefix
Date: Fri, 21 Mar 2025 21:48:13 +0000
Message-ID: <387304.c2744513044@nixpkgs.nixlore.dev>
In-Reply-To: <387304@nixpkgs.nixlore.dev>
References: <387304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387304#issuecomment-2744513044
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah this removes the error on my machine. At this point I don't think it would be very useful to refactor the PRs, since two have already been in master for weeks 🤷
It would be nice if contentAddressedByDefault was actually in the test suite.. but that's not the place to discuss that I guess
