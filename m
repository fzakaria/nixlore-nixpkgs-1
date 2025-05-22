From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-conduit: 0.9.0 -> 0.10.3
Date: Thu, 22 May 2025 21:03:07 +0000
Message-ID: <409425.c2902566042@nixpkgs.nixlore.dev>
In-Reply-To: <409425@nixpkgs.nixlore.dev>
References: <409425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409425#issuecomment-2902566042
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we merged a bit fast here as we haven't tagged the rocksdb maintainers.

@magenbluten sorry to tag you a little too late, is the change ok with you ? If you feel that this should be given more time, I think it's understandable.

After a brief check, searching for other rocksdb dependents, there is zstd, I'm hoping the merge doesn't break too many things.
