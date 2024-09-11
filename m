From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tetrio-plus: split into seperate derivation
Date: Wed, 11 Sep 2024 22:49:02 +0000
Message-ID: <341251.c2344835648@nixpkgs.nixlore.dev>
In-Reply-To: <341251@nixpkgs.nixlore.dev>
References: <341251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341251#issuecomment-2344835648
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like there's a precedent for this with Vencord and OpenASAR, so LGTM!

> Do we want to switch `tetrio-desktop`'s `version` to just be `9`? Upstream seems to only be using integer versions, and it would save us some `lib.versions.major` calls.

sounds good to me!

> Is it OK to reference `tetrio-desktop`'s `src` and `version` like this in general?

I think so.
