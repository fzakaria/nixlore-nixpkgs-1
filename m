From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows: cleanup & refactor checkouts
Date: Mon, 26 May 2025 07:51:19 +0000
Message-ID: <410791.c2908889664@nixpkgs.nixlore.dev>
In-Reply-To: <410791@nixpkgs.nixlore.dev>
References: <410791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410791#issuecomment-2908889664
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `gitTracked`
> 
> This actually sets `shallow = true;` but I encountered another bug in nix, where the revCount is computed anyway. This is also fixed in: [NixOS/nix#13260](https://github.com/NixOS/nix/pull/13260)

Ah, OK. I was about to test that again, because I thought I actually tried adding `shallow=1`, too. But that should explain my observation.
