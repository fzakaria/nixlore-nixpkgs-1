From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 03 Jun 2024 13:08:10 +0000
Message-ID: <290715.c2145162308@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2145162308
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just out of curiosity, how did you find out this?
> 
> Open the src tgz in file roller... There are some .node files in `package/dist/`.

Hmm they seem to be targetting only Darwin and Windows... I managed to remove them and `pnpm_{8,9}` built fine for me. Let's see what CI says for Darwin:

@ofborg build pnpm_8 pnpm_9

Also, I pushed a small addition to the docs mentioning the lack of support for monorepos and worksapces, so I think this will be ready once CI is greener.
