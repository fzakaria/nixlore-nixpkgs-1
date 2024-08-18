From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Sun, 18 Aug 2024 12:33:19 +0000
Message-ID: <335593.c2295246001@nixpkgs.nixlore.dev>
In-Reply-To: <335593@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#issuecomment-2295246001
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could do `export 2>/dev/null | install -m 0600 /dev/stdin`? Not sure if it’d be any better.

We should probably leave a comment explaining that we’re writing it strangely to avoid a Darwin kernel bug.
