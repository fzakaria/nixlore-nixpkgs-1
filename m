From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Wed, 10 Jul 2024 04:40:40 +0000
Message-ID: <325935.c2219537222@nixpkgs.nixlore.dev>
In-Reply-To: <325935@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#issuecomment-2219537222
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3.12 patch is the one authored by the pynose maintainer (or at least the metadata claims that authorship, which isn’t necessarily proof positive). So, uh, I guess at least we have confirmation that that one is intended to be LGPL now. The 3.11 one seems too trivial and mechanical to be eligible for copyright protection anyway.

I do think that this seems like a better approach than pulling in further updates from the pynose upstream.
