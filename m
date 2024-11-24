From: "unlsycn" <unlsycn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.87.0 -> 1.93.1
Date: Sun, 24 Nov 2024 18:00:58 +0000
Message-ID: <357594.c2496140753@nixpkgs.nixlore.dev>
In-Reply-To: <357594@nixpkgs.nixlore.dev>
References: <357594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357594#issuecomment-2496140753
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building an updated version of circt `1.95.1`, and it seems to have more issues with tests. We may have to change some build steps to build the newer versions. I will check on this later when I have some time.

The integration test in 1.95.1 is broken by https://github.com/llvm/circt/pull/7884 and https://github.com/llvm/circt/pull/7886 (in x86_64-linux). I will bump it once they get merged.
