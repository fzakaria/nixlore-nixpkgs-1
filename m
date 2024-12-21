From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldbPlugins: drop llvm/clang rebuild
Date: Sat, 21 Dec 2024 11:35:06 +0000
Message-ID: <366401.c2558090874@nixpkgs.nixlore.dev>
In-Reply-To: <366401@nixpkgs.nixlore.dev>
References: <366401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366401#issuecomment-2558090874
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK; I do see one fewer rebuild in that case. So, still two rebuilds of llvm-16.0.6 and the sources. Looks good to me if that is what you're expecting.
