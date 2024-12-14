From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtbloader: init at 1.2.2
Date: Sat, 14 Dec 2024 15:02:17 +0000
Message-ID: <365174.c2543144361@nixpkgs.nixlore.dev>
In-Reply-To: <365174@nixpkgs.nixlore.dev>
References: <365174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365174#issuecomment-2543144361
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thoughts:
- Packaging dtbloader is probably the easy part, I think people would also want to see some PoC of how this is integrated with the  ISO and the installed system.
- We should be aware that dtbloader is not the final solution to the problem, and hopefully something better will come along in the future. (See this blog post: https://samuel.dionne-riel.com/blog/2024/12/05/dtb-loading-is-harder-than-it-looks.html ) So even if we integrate it, it should be easy to add other solutions too, and we should be ready to rip out dtbloader support once we have something better.
