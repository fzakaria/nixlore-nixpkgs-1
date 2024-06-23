From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isa-l: fix darwin aarch64 build
Date: Sun, 23 Jun 2024 23:34:53 +0000
Message-ID: <321482.c2185359999@nixpkgs.nixlore.dev>
In-Reply-To: <321482@nixpkgs.nixlore.dev>
References: <321482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321482#issuecomment-2185359999
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo All the errors are from the gzip modules. Failures are primarily `igzip_lib.IsalError: incomplete or truncated stream`

I'll have a look at this soon - maybe there's another obvious backport to do. (unless someone else gets there earlier)
