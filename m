From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Thu, 21 Mar 2024 01:36:30 +0000
Message-ID: <296751.c2011026161@nixpkgs.nixlore.dev>
In-Reply-To: <296751@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#issuecomment-2011026161
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose running nixpkgs-review on Linux is the safest course of action to make sure the rebuilds are the ones we expect (i.e. only the schemes and associated outputs).

You can see the list of rebuilds in "Details" for ofborg-eval. In fact, nixpkgs-review by default tries to use that same evaluation if it is available.
