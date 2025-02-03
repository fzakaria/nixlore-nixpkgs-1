From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustPlatform.fetchCargoTarball: deprecate
Date: Mon, 03 Feb 2025 18:57:04 +0000
Message-ID: <378288.c2631810972@nixpkgs.nixlore.dev>
In-Reply-To: <378288@nixpkgs.nixlore.dev>
References: <378288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378288#issuecomment-2631810972
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified using the old OfBorg eval checks that there are no warnings on staging-next, so it's time! Since CI can't catch it, we'll probably see new PRs introducing uses of fetchCargoTarball that will warn for some time to come, sadly.

Still happy to take feedback on wording.
