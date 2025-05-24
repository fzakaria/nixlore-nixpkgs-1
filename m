From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatprove: fix building with gcc 14
Date: Sat, 24 May 2025 13:43:05 +0000
Message-ID: <407720.c2906839682@nixpkgs.nixlore.dev>
In-Reply-To: <407720@nixpkgs.nixlore.dev>
References: <407720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407720#issuecomment-2906839682
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc commit `21c83cd4732 Fix spurious visibility error with partially parameterized formal package` is responsible for the build failure.
