From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Wed, 18 Dec 2024 18:18:43 +0000
Message-ID: <347194.c2551986252@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2551986252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> your suggestions would be:
> 
>     1. Preserve the behaviour of `pytestFlagsArray` and `unittestFlagsArray` when `__structuredAttrs = false`.
> 
>     2. Add flags `pytestFlags` and `unittestFlags` as the new and conforming interfaces.
> 
>     3. Unify everything else and break backward compatibility as needed.
> 
> 
> Is that right?

Correct!

> I'll go ahead and proceed if such an amount of backward compatibility is acceptable.

I think the breaking changes in 3. are technically breaking changes, but... are not going to break much in practice. The `xxxFlagsArray`s are much more so, but we work around breaking them for now. So all good.
