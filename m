From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 14:21:01 +0000
Message-ID: <371082.r2567289468@nixpkgs.nixlore.dev>
In-Reply-To: <371082@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#pullrequestreview-2567289468
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No blocking comments, just some doodling around the edges. The error case I keep thinking about is these Nix calls failing, but if they do so in practice, I'll submit the PR to move them to a string-based error reporting myself, I think.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
