From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killerbee: fix build
Date: Wed, 13 Nov 2024 05:23:44 +0000
Message-ID: <355417.c2472421632@nixpkgs.nixlore.dev>
In-Reply-To: <355417@nixpkgs.nixlore.dev>
References: <355417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355417#issuecomment-2472421632
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way I think we can fix this error is by updating scapy to 2.6.1 in https://github.com/NixOS/nixpkgs/pull/355586. I think that https://github.com/secdev/scapy/pull/4558 will fix the error in the build log.
