From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 04:32:33 +0000
Message-ID: <336454.c2316694887@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2316694887
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it’s more incorrect and misleading to show “future” changes that are not in the package version being looked up.

I agree that it matters less for linking to changelog files in a repository using `src.rev`, since at least it's still a complete document (although what happens if `src` is completely overwritten, say, to an `applyPatches`?). I still disagree in general: A changelog should be just that, a log of changes. We shouldn't confuse users by intentionally linking to an intentionally out of date document.

I also see the `meta` parameter as referring to attributes of the project itself, and less about how it's been packaged (with the obvious exception of `sourceProvenance`). In that regard, the URL really ought not to change with the version.
