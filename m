From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: fix test failures due to env vars
Date: Wed, 16 Oct 2024 05:36:28 +0000
Message-ID: <348031.c2415774998@nixpkgs.nixlore.dev>
In-Reply-To: <348031@nixpkgs.nixlore.dev>
References: <348031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348031#issuecomment-2415774998
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we already have a working patch (pending upstream), I think it would be better to vendor it (instead of disabling all the tests as is currently implemented in #348935). The patch is small and straightforward so it should be okay. What do you think? cc @alyssais @fabianhjr

I have rebased this PR with the vendored patch on top of #348935.
