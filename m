From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 17:46:06 +0000
Message-ID: <385040.c2741232073@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2741232073
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I was trying to keep the tests closer to real-world, but I guess it’s too much config? I dropped a couple modules, but in the future, I would like to test a post which would require upload.

> This is absurd.... Can we somehow move this out of this test?

I see you also checked pull request for the Ejabberd-using-Nix-config as well. Its config block was over 400 lines of config in the test. This is now around 200, & it’s about as condensed as you can get without trying to put it in another file which requires a lot of inputs (in the `let` block). Ejabberd isn’t just a chat system, so its defaults come with very few things on by default.
