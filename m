From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable cuDNN & NCCL only if available
Date: Mon, 04 Dec 2023 18:24:53 +0000
Message-ID: <272082.r1763121050@nixpkgs.nixlore.dev>
In-Reply-To: <272082@nixpkgs.nixlore.dev>
References: <272082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272082#pullrequestreview-1763121050
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

The only hypothetical concern (aside from formatting) I have is that if we break cudaPackages and somehow lose the cudnn atribute, we're going to silently build pytorch without it. That seems like a rather unlikely scenario

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
