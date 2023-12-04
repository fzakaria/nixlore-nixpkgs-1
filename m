From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable cuDNN & NCCL only if available
Date: Mon, 04 Dec 2023 18:34:55 +0000
Message-ID: <272082.c1839240969@nixpkgs.nixlore.dev>
In-Reply-To: <272082@nixpkgs.nixlore.dev>
References: <272082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272082#issuecomment-1839240969
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configurationPhase succeeds, and I don't think it makes sense to run do the full builds until we have merged the other PRs
