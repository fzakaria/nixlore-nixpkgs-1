From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Fri, 23 May 2025 23:26:51 +0000
Message-ID: <368598.c2906013165@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2906013165
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (longer-term I'd like 'exotic' JDKs like EA versions to live outside of nixpkgs, but that's not entirely trivial.

I personally think that (at least the latest) EA version(s) should be available in `unstable` nixpkgs longer-term in some fashion, but I respect the opinions and experience of the contributors and those with more experience and knowledge than me. I've been migrating to Nixpkgs from other places such as SDKMAN! and Debian, both of which provide access to EA JDKs and seem to handle the issue fairly well.

Developers are aware that EAs are risky and the vast majority avoid them. But making them available earlier helps the ecosystem and makes it stronger.

I know there are lifecycle and workflow issues involved and would like to learn more about them and maybe help to solve them. If it is decided to have it live outside Nixpkgs, I would also like to help with that.
