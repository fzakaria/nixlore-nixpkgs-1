From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 16:10:27 +0000
Message-ID: <340059.c2334387961@nixpkgs.nixlore.dev>
In-Reply-To: <340059@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#issuecomment-2334387961
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, I indeed managed to do what I want with just `overrideAttrs`, and I find the hackiness level is reasonable:

https://gitlab.com/nobodyinperson/nixconfig/-/blob/2739a2e8df08a007d3003f3fc7ef5b04de57e88e/forgejo.nix#L5-L60

Anyway, thanks for your time reviewing this PR and sorry to have bothered you 🙏
