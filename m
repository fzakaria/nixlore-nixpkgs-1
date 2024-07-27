From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{blackdiag,seqdiag,actdiag,nwdiag}: drop nose dependency
Date: Sat, 27 Jul 2024 13:48:20 +0000
Message-ID: <330396.r2203178252@nixpkgs.nixlore.dev>
In-Reply-To: <330396@nixpkgs.nixlore.dev>
References: <330396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330396#pullrequestreview-2203178252
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

The two pull requests we’re vendoring here are included in a fork by the author of one of them at https://github.com/yuzutech/blockdiag, which also has other clean‐ups. I think we should strongly consider switching to that instead of applying more patches, as it seems unlikely that they’ll ever be merged upstream.
