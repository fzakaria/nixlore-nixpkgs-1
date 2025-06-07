From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Sat, 07 Jun 2025 21:01:25 +0000
Message-ID: <414234.c2953023879@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2953023879
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though now that I think about it, why the fuck is qpdf calling jemalloc's free, when it's namespaced? Is something redirecting the global malloc/free to the Rust ones?
