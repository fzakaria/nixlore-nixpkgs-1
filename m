From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: use hasSharedLibraries instead of isStatic
Date: Wed, 18 Dec 2024 15:31:03 +0000
Message-ID: <362848.c2551625162@nixpkgs.nixlore.dev>
In-Reply-To: <362848@nixpkgs.nixlore.dev>
References: <362848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362848#issuecomment-2551625162
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see! So really we should basically always be checking hasSharedLibraries instead of isStatic?
