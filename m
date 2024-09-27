From: "WilliamHsieh" <WilliamHsieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.4 -> 3.5
Date: Fri, 27 Sep 2024 09:12:32 +0000
Message-ID: <344844.c2378821671@nixpkgs.nixlore.dev>
In-Reply-To: <344844@nixpkgs.nixlore.dev>
References: <344844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344844#issuecomment-2378821671
X-GitHub-Login: WilliamHsieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i saw this in the changelog
> Add --enable-jemalloc to build with jemalloc memory allocator (since glibc
  malloc is so poor).

Would it make sense to add this option in the current PR, or would it be better to create a separate PR for it?
