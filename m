From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: use hasSharedLibraries instead of isStatic
Date: Wed, 18 Dec 2024 16:07:14 +0000
Message-ID: <362848.c2551722378@nixpkgs.nixlore.dev>
In-Reply-To: <362848@nixpkgs.nixlore.dev>
References: <362848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362848#issuecomment-2551722378
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I see! So really we should basically always be checking hasSharedLibraries instead of isStatic?

Not sure in what other cases it needs to be checked, but yes, I believe hasSharedLibraries should often be more correct.
