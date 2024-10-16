From: "jee-mj" <jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] canarytail-client: add package to nixpkgs
Date: Wed, 16 Oct 2024 01:14:07 +0000
Message-ID: <345820.c2415492991@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820#issuecomment-2415492991
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches are only addressing changes in its dependencies / programming
language.

The core functionality of the application remains the same.

As maintainer, I am available for first-response regarding packaging issues.

Security issues are largely around the algorithm used. The source code can
be inspected and seen that it’s largely programmed using best practices and
the main forseeable security-consideration is regarding the encryption
technology vs improvements in computation which is a time-eternal
consideration.

Most of the time, the vulnerability will exist outside of this package such
as social engineering or the rest of the software stack.

Moreover, the package only pulls in two dependencies outside of golang
native packages `alecthomas/kong` and `stretchr/testify`— of this, [kong](
https://github.com/alecthomas/kong) is the only package that is used in a
build and it is a CLI parser.

If the package is sunset automatically, I’ll fork it myself if someone
senior isn’t willing to do so.

On Wed, 16 Oct 2024 at 11:51, Emily ***@***.***> wrote:

> I am concerned about packaging software that hasn’t been touched upstream
> in over a year and that doesn’t build out of the box without patching. If
> this is effectively an abandoned experiment, do we have confidence that
> someone else will step in to fix the build if it breaks again in the
> future? Since this is a security‐sensitive package, what if there are
> vulnerabilities?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/345820#issuecomment-2415416895>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AG2B6W5V5VZ5KYFJGRU4HT3Z3W2CZAVCNFSM6AAAAABPGY7YQWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDIMJVGQYTMOBZGU>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
