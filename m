From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm-manpages: fix eval on Darwin
Date: Wed, 20 Nov 2024 23:26:33 +0000
Message-ID: <357697.c2489743257@nixpkgs.nixlore.dev>
In-Reply-To: <357697@nixpkgs.nixlore.dev>
References: <357697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357697#issuecomment-2489743257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatter is unhappy, and we really need to get this out of the bootstrap, but LGTM otherwise. Won’t merge before ofborg confirms the lack of rebuilds.
