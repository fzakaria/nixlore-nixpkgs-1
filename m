From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.customisation: add makeOverridableGeneric
Date: Wed, 28 Feb 2024 14:48:58 +0000
Message-ID: <288431.c1969147666@nixpkgs.nixlore.dev>
In-Reply-To: <288431@nixpkgs.nixlore.dev>
References: <288431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288431#issuecomment-1969147666
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a good idea.

I personally hope that one day there won't be any custom overriders -- everything is passed properly to `stdenv.mkDerivataion` (either directly or under `passthru`), and we can override every attributes with `<pkg>.overrideAttrs`. However, as we currently still have/need custom overriders, it would be great to define them in a unified manner.

> This sounds similar to #234651

They are both utilities to help build helper definition, but serve different purposes. Nevertheless, they both reflect the imperfect status quo where build helpers still have a lot of arguments that cannot be passed into `stdenv.mkDerivation`.
