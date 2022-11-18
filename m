From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Fri, 18 Nov 2022 04:46:21 +0000
Message-ID: <295044.c1988794979@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988794979
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify, do you mean "it does not change the hash with existing
implementations", or "after we close this issue we will ensure that
empty/default args will no longer change the hash"?

On Thu, Nov 17, 2022, 9:33 AM Robert Hensing ***@***.***>
wrote:

> A modular mkDerivation would only provide the defaults it needs, but
> provide them nonetheless, making it a potentially simpler and more
> efficient solution for the problem to be solved in NixOS/nixpkgs#201131
> <https://github.com/NixOS/nixpkgs/pull/201131> which can be summarized by
> the requirement:
>
> Setting a mkDerivation argument to its empty and default value should have
> no effect on the derivation hash.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/nixpkgs-architecture/issues/issues/3#issuecomment-1318812550>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYR2QQHMCH4PIUM6RBTWIZF5RANCNFSM535TQOKA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
