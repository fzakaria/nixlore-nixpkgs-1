From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: 0.6.1 -> 0.7.0
Date: Thu, 12 Sep 2024 17:12:33 +0000
Message-ID: <333589.c2346830424@nixpkgs.nixlore.dev>
In-Reply-To: <333589@nixpkgs.nixlore.dev>
References: <333589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333589#issuecomment-2346830424
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some packages where there are large improvements in the upstream repository after the latest upstream version, and no clear timeline for the next release, we package both the latest released version, and a fresher version using a somewhat arbitrary recent commit as the source.

The thing is that in this case, we're combining a fork of the upstream with the upstream, because the fork only implements `curl-impersonate-chrome` and upstream impersonates `curl-impersonate-chrome` (but an older version) and `curl-impersonate-firefox`.

This is why I chose to mix both packages instead of making a new version of it, because if I had made a new version with only the fork, it'd have missing functionality that people might've wanted.
