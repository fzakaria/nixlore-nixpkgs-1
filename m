From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Thu, 23 May 2024 02:44:15 +0000
Message-ID: <313539.c2126087125@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#issuecomment-2126087125
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting quick look at the optimizations this can produce. In this example, I used bash.

Standard - 1.1MB
LLVM - 971KB
LLVM w/ CPU model optimizations - 970KB

We save about 1KB of memory on Apple Silicon for bash.
