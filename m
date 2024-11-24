From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] beets: 2.0.0 -> 2.2.0
Date: Sun, 24 Nov 2024 07:05:20 +0000
Message-ID: <358086.r2456638546@nixpkgs.nixlore.dev>
In-Reply-To: <358086@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086#pullrequestreview-2456638546
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty good to me! Thanks a lot, I wonder why only now I got pinged for a review. Ideally, I'd have liked to see the changes in a different order. The following 4, are fixes / improvements to the current state of the package (many thanks for that!):

```
beets: add @montchr as co-maintainer
beetsPackages.extrafiles: remove broken/unmaintained plugin
beets: mark builtin acousticbrainz plugin as deprecated
beets: alphabetize builtin plugins
beets: small reformatting and dead code removal
```

And the rest of the PR is really only an update to `beets-{,un}stable`, so can be squashed to 2 commit:

```
beets-stable: 2.0.0 -> 2.1.0
beets-unstable: 2.0.0-unstable-2024-05-25 -> 2.1.0-unstable-2024-11-22
```
