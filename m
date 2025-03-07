From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal: move source to a separate package
Date: Fri, 07 Mar 2025 14:31:09 +0000
Message-ID: <377238.c2706594517@nixpkgs.nixlore.dev>
In-Reply-To: <377238@nixpkgs.nixlore.dev>
References: <377238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377238#issuecomment-2706594517
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this way source will be cached two times

How? Derivation can be built only once

> EDIT: maybe there's other ways....... than exposing this as a package?

This is the only way I found, but I am open to ideas

This way we also provides a general description for the astal namespace without being specific to one of the modules.
