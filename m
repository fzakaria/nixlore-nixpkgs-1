From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Fri, 15 Dec 2023 14:26:34 +0000
Message-ID: <272029.c1857969916@nixpkgs.nixlore.dev>
In-Reply-To: <272029@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#issuecomment-1857969916
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like us to consider enabling this only from 6.7 onwards.  6.6 will be an LTS, and that means we'll keep it around for a long time, and we'd have to keep adding more and more Rust patches to it.  Whereas if we wait for one more kernel release, we get a whole year of not having to do that.  We already have 6.7 as linux_testing, so there's no need to actually delay this PR waiting for 6.7 to release.
