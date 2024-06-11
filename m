From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 18:18:52 +0000
Message-ID: <318935.c2161355236@nixpkgs.nixlore.dev>
In-Reply-To: <318935@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#issuecomment-2161355236
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on what @inclyc was saying, it seems to be a bit more subtle than I realized. Will leave it up to you guys if you want to add cmake as a build time dependency

Could you please test if adding `cmake` works for your environment? If there are something still failing maybe we should add llvm then.
