From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Fri, 09 Feb 2024 08:53:45 +0000
Message-ID: <284551.c1935545111@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1935545111
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can also be used as an alternative to other sum type representations that aren't merged yet.

Just for the reference: this is not a substitute for all use-cases of `taggedSubmodule` though: for instance, in Nextcloud you have e.g. the option `dbtype` and if that's `sqlite`, `dbuser`/`dbpass`/etc are invalid whereas it is required for `dbtype` being `mysql` and `psql`.
