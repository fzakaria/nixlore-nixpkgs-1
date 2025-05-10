From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher: fix build for GCC 14
Date: Sat, 10 May 2025 20:19:36 +0000
Message-ID: <405905.c2869139968@nixpkgs.nixlore.dev>
In-Reply-To: <405905@nixpkgs.nixlore.dev>
References: <405905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405905#issuecomment-2869139968
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm 90% sure just adding `autoreconfHook` will fix this problem. The configure file was presumably generated with an ancient version of autoconf, it's not like that's hand written code.
