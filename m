From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: update vulnerability description
Date: Mon, 02 Sep 2024 03:52:06 +0000
Message-ID: <338006.c2323761440@nixpkgs.nixlore.dev>
In-Reply-To: <338006@nixpkgs.nixlore.dev>
References: <338006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338006#issuecomment-2323761440
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wording is inherited from https://github.com/NixOS/nixpkgs/pull/334638, and is based on [the upstream statement in the libolm repository](https://gitlab.matrix.org/matrix-org/olm#important-libolm-is-now-deprecated):

> As such as of July 2024, libolm is now officially deprecated - **please do not use it going forwards**.  The Matrix cryptography team sadly does not have bandwidth to maintain both vodozemac and libolm, and all of our maintenance effort will go into vodozemac.

so it’s almost a direct quote. Not much to say beyond that as all sides were pretty thoroughly hashed out in the original PR.
