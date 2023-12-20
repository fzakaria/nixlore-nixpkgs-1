From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: Fix empty bzlmod lock file
Date: Wed, 20 Dec 2023 09:15:47 +0000
Message-ID: <273774.c1864119024@nixpkgs.nixlore.dev>
In-Reply-To: <273774@nixpkgs.nixlore.dev>
References: <273774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273774#issuecomment-1864119024
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PTAL, I have incorporated the patch from https://github.com/bazelbuild/bazel/pull/20612 and added a regression test adapted from #262152
