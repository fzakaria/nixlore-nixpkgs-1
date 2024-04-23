From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Tue, 23 Apr 2024 13:49:18 +0000
Message-ID: <305920.c2072372296@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2072372296
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So testing this depends on two things:
1. `rocblas` is broken on master. It's fixed in #298388, but I'm not sure when #298388 will get merged. So I'm considering split out the `rocblas` fix into a separate PR that we can merge first.
2. `cmake` update broke HIP #305641. I have a fix for this that I'll send for review soon.
