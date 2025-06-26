From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri: 0.4.1 -> 0.5.0
Date: Thu, 26 Jun 2025 10:32:08 +0000
Message-ID: <415445.c3008008194@nixpkgs.nixlore.dev>
In-Reply-To: <415445@nixpkgs.nixlore.dev>
References: <415445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415445#issuecomment-3008008194
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Sigh*, `lomiri-keyboard` seems to need abit more work to really function…

Good thing is that it's *technically* not necessary. I guess the error in the logs about a missing `lomiri-keyboard` service to start isn't really a huge deal.

Let's scale this back to *just* the bump, and handle `lomiri-keyboard` another time.
