From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Fri, 29 Nov 2024 23:43:29 +0000
Message-ID: <359744.c2508736357@nixpkgs.nixlore.dev>
In-Reply-To: <359744@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#issuecomment-2508736357
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, is the rationale behind having `goFlags` the fact that lists are more ergonomic to use with overrideAttrs?

It's because a list is more structured than a string, and I hope to keep having a way to specify GOFLAGS with a list. As you said, the main benefit would be a smoother `overrideAttrs` experience.
