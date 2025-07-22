From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Tue, 22 Jul 2025 23:50:03 +0000
Message-ID: <425335.c3105160112@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3105160112
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pin textual and dependent packages to the latest working cached commit: d806a8e152f683fe3e40a16e8e288d4db52e19dd (2025-07-13), or 9b008d60392981ad674e04016d25619281550a9d (2025-07-08) which had 2-3 times less packages failing as the prior commit

I understand that many packages and probably people's workflow depend on this build failure, but I still didn't find enough time for this, maybe on Sunday but it's still not a guarantee from me :(

@dtomvan do you have the capacity to work on this?
