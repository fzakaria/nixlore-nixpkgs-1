From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 04:44:35 +0000
Message-ID: <336454.c2316705573@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2316705573
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case I don’t know what purpose the `changelog` serves in general. It seems clearly intended to allow users to check changes in packages to me, which is why it encodes the version. Otherwise it’s just a fairly random link that seems pointless for us to have. (I do think `downloadPage` is pointless by the same token, which is presumably why few packages set it.)

`license`, `broken`, `maintainers`, …, are also affected by packaging decisions, so I don’t see the argument of `meta` being about the project independent of packaging as particularly compelling.

FWIW, version‐specific changelogs are explicitly sanctioned by the manual:

> A link or a list of links to the location of Changelog for a package. A link may use expansion to refer to the correct changelog version. Example: `"https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}"`
