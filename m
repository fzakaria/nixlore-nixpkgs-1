From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Sun, 05 Nov 2023 22:51:58 +0000
Message-ID: <264599.c1793871780@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#issuecomment-1793871780
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this agreeable?

I think this is right. We still probably have to patch some downstream apps (torch, opencv?) on master, because otherwise your modules+jetson support PR is blocked for _a while_

> are you open to reviewing changes that possibly affect this patch

I'm up for reviewing such changes as well

> AFAIU I won't be able to do that without nvidia hardware, so I can't do that, correct

I'll just note that one doesn't need nvidia hardware to run the builds
