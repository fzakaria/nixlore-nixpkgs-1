From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Tue, 31 Oct 2023 15:12:49 +0000
Message-ID: <264599.r1706577018@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#pullrequestreview-1706577018
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM from the cudaPackages perspective, and I understand you've already verified the patch is sufficient to build `cudaPackages.saxpy`

Waiting for someone familiar with nixpkgs' glibc to sign off

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
