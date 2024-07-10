From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: relax deps, add cuda stdenv
Date: Wed, 10 Jul 2024 19:21:07 +0000
Message-ID: <326145.c2221258053@nixpkgs.nixlore.dev>
In-Reply-To: <326145@nixpkgs.nixlore.dev>
References: <326145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326145#issuecomment-2221258053
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current package has an infinite recursion issue because of `rec`, and also I see there's a `broken = !rocmSupport && !cudaSupport` - is this intended to mean "at least one back-end has to be enabled"?
