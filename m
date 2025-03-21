From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 02:41:33 +0000
Message-ID: <390602.c2742109276@nixpkgs.nixlore.dev>
In-Reply-To: <390602@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#issuecomment-2742109276
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why's this not a problem with homebrew? https://github.com/Homebrew/homebrew-core/blob/4cd5165d5645d6cc0c7e10f543c2bceddfd44b32/Formula/j/jbigkit.rb

I'm sorry, I got caught up in the patches and didn't realize that these patches were not needed for the Darwin platform. I have fixed this in the new commit that I have pushed.
