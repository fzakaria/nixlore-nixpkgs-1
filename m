From: "alliumm" <alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wt: 4.11.1 -> 4.11.3
Date: Sun, 09 Feb 2025 22:36:23 +0000
Message-ID: <374339.c2646631670@nixpkgs.nixlore.dev>
In-Reply-To: <374339@nixpkgs.nixlore.dev>
References: <374339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374339#issuecomment-2646631670
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the build broke in 50165c4f7eb48ce82bd063e1fb8047a0f515f8ce. The latest wt commit compiles but will cause a build failure for lms.
