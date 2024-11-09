From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-dump-anon: use latest postgresql available
Date: Sat, 09 Nov 2024 10:21:44 +0000
Message-ID: <354526.c2466161213@nixpkgs.nixlore.dev>
In-Reply-To: <354526@nixpkgs.nixlore.dev>
References: <354526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354526#issuecomment-2466161213
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this won't land in 24.11, so umless we merge this thing first, we'll ship a partly broken package on 24.11.

Yeah, I know, so agree on doing what is proposed here temporarily.

I was just thinking about how to prevent this in the future.. but the only way to prevent a temporarily broken test in this case, is to make sure that `postgresql` is always the latest version, bumping at the same time that the new major is added.

Which is kind of an argument against the "let's split the init of new major and bump of `postgresql`" that we discussed earlier.
