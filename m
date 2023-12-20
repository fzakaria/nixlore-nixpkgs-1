From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Wed, 20 Dec 2023 14:49:14 +0000
Message-ID: <272029.c1864603837@nixpkgs.nixlore.dev>
In-Reply-To: <272029@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#issuecomment-1864603837
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I've rebased this PR and limited the changes to Linux 6.7 (`linux_testing`). The kernel builds, but otherwise, it's a bit hard to test, because `staging` seems b0rken. `perl5.38.2-XML-LibXML-2.0209` which is a dependency of the test driver doesn't build. :crying_cat_face:
