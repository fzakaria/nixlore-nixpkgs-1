From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Wed, 17 Jan 2024 18:15:25 +0000
Message-ID: <281371.c1896355420@nixpkgs.nixlore.dev>
In-Reply-To: <281371@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#issuecomment-1896355420
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated, rebased, and renamed the PR.

@SomeoneSerge can you give it another round of review? I minimized the changes so all this PR does is pass `coreutils` from `targetStdenv`.
