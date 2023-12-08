From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: Enable Darwin platform, cleanup
Date: Fri, 08 Dec 2023 00:17:10 +0000
Message-ID: <272749.c1846302810@nixpkgs.nixlore.dev>
In-Reply-To: <272749@nixpkgs.nixlore.dev>
References: <272749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272749#issuecomment-1846302810
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes proposed in PR have worked well on my Darwin machine, yet I'm currently uncertain whether the default clang for darwin is truly >14. Can someone with more expertise and knowledge in this field confirm?

LLVM Clang 16 since release 23.11.
