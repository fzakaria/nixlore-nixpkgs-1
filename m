From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Thu, 02 Jan 2025 12:06:11 +0000
Message-ID: <370176.c2567676250@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#issuecomment-2567676250
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's a good point! Does it build with `-D_GLIBCXX_COMPLEX -D_LIBCPP_COMPLEX` (the first one is the libstdc++ equivalent)? If it does, I think we can keep it as a workaround for now while your upstream fix is reviewed (in which case, please add a comment above the workaround linking to your upstream MR, as you currently do with the patch).
