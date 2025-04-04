From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Fri, 04 Apr 2025 15:43:55 +0000
Message-ID: <395593.c2779136809@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#issuecomment-2779136809
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll wait for the explanation, but to clarify, I only care about this package broken during build because it pops up as a failure when I run `nixpkgs-review` for unrelated packages (like `pytorch`) and so I have to take a look into why it fails. If you believe the package shouldn't be built at all, I am happy to oblige.
