From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Fri, 28 Mar 2025 19:54:03 +0000
Message-ID: <392992.c2762311640@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2762311640
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal I think you should also rule out that the data that mumble loads out of your home directory is in some way faulty that leads to errors with the newer poco version. I would move it away and test how mumble starts. If that fails, then we have a better lead to pinpoint the actual problem.
