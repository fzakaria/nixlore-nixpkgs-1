From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Wed, 19 Mar 2025 02:17:13 +0000
Message-ID: <390602.c2735151716@nixpkgs.nixlore.dev>
In-Reply-To: <390602@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#issuecomment-2735151716
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appologize for I made a mistake in deleting some of the linked libraries, which caused issues with using this package as a shared library on Darwin. This has been resolved in the new commit that has been pushed.
