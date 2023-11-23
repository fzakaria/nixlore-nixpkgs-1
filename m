From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Thu, 23 Nov 2023 18:31:12 +0000
Message-ID: <266456.c1824807478@nixpkgs.nixlore.dev>
In-Reply-To: <266456@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#issuecomment-1824807478
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~The `ofborg` error was on the [`ofborg-eval-nixpkgs-manual`](https://gist.github.com/GrahamcOfBorg/bd13769eee5f5c82a074e30742fb45e9). I don't think it's related to the pushed changes since the error occurs `while evaluating the attribute 'buildPhase' of the derivation 'nixpkgs-manual'`, which I believe is not affected by this PR.~

~Any thoughts on this?~

It was just a coincidence. A new evaluation succeeded.
