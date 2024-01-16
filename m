From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: use absolute paths instead of "portable" strategy
Date: Tue, 16 Jan 2024 21:14:48 +0000
Message-ID: <281217.c1894523554@nixpkgs.nixlore.dev>
In-Reply-To: <281217@nixpkgs.nixlore.dev>
References: <281217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281217#issuecomment-1894523554
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just figured out that to resolve the problem on non-NixOS systems described in the previous comment, it's sufficient to modify `PATH` in the wrapper. So I added a commit doing that. See its commit message for details.
