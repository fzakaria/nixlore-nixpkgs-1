From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s_1_31: 1.31.1+k3s1 -> 1.31.2+k3s1
Date: Wed, 30 Oct 2024 17:24:33 +0000
Message-ID: <352182.c2447875883@nixpkgs.nixlore.dev>
In-Reply-To: <352182@nixpkgs.nixlore.dev>
References: <352182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352182#issuecomment-2447875883
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages build fine for me and test pass as well, however, I can only test on x86_64-linux and ofborg says the multi-node test fails on aarch64-linux. I think this is a flaky test because the logs don't make sense to me, is there a way to tell ofborg to run the tests on aarch64 again?

Otherwise LGTM
