From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use binaryWrapper on darwin
Date: Tue, 06 May 2025 22:56:32 +0000
Message-ID: <404775.c2856397028@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775#issuecomment-2856397028
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment suggested to add some tests for the wrapper the last time we made the mistake: https://github.com/NixOS/nixpkgs/pull/385148#issuecomment-2684747783 We should probably heed this advice now...

My understanding of the issue is that `--run` is supported for shell wrapper only. I hope it's not some architectural stopper and just an oversight / missing feature parity. I'll take a look.
