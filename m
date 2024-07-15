From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-lint: remove nose dependency
Date: Mon, 15 Jul 2024 00:00:19 +0000
Message-ID: <327220.r2176740538@nixpkgs.nixlore.dev>
In-Reply-To: <327220@nixpkgs.nixlore.dev>
References: <327220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327220#pullrequestreview-2176740538
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No strong opinions about the coverage testing (is there an obstacle to just running the unmodified test suite?) but this looks good to me; upstream doesn’t mention nose at all any more. I wonder how many totally unused Python dependencies we have in tree…

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
