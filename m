From: "LiberalArtist" <LiberalArtist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] racket: refactor and add features, 8.14 -> 8.15, mark Darwin as `badPlatforms`
Date: Wed, 08 Jan 2025 22:16:19 +0000
Message-ID: <365194.c2578777298@nixpkgs.nixlore.dev>
In-Reply-To: <365194@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194#issuecomment-2578777298
X-GitHub-Login: LiberalArtist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it could be no more possible to extend the minimal distribution to a full one with raco pkg after installation, for lack of runtime dependencies. I don't know if this is part of the public interface of which all breaking changes must be documented.

I haven't reviewed this PR in detail, but I wrote in https://github.com/NixOS/nixpkgs/issues/209660#issuecomment-1621942022 about how we handle this in Guix.
