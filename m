From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Tue, 31 Oct 2023 17:55:35 +0000
Message-ID: <264599.r1706945629@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#pullrequestreview-1706945629
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be a noop in non-aarch64, non-linux, non-cuda builds.

I'll defer to @Ma27 for final merge, but I'm fine with this.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
