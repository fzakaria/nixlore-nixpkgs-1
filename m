From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.25.3 -> 1.26.1
Date: Sun, 25 May 2025 22:33:12 +0000
Message-ID: <409069.c2908128333@nixpkgs.nixlore.dev>
In-Reply-To: <409069@nixpkgs.nixlore.dev>
References: <409069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409069#issuecomment-2908128333
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build is failing because python3Packages.pymupdf isn't updated. But when I tried to fix that, I got some more errors. I think I got it working in #410552, if you want to take a look?
