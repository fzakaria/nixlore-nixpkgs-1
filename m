From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] casadi: init at 3.6.6
Date: Wed, 07 Aug 2024 22:29:25 +0000
Message-ID: <331343.c2274457623@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343#issuecomment-2274457623
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased to fix conflict following https://github.com/NixOS/nixpkgs/pull/325214, and also removed some darwin support. I thought it was working, but some openmpi issues were hidden, ref. https://github.com/NixOS/nixpkgs/pull/332983
