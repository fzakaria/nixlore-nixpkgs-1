From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Tue, 23 Jul 2024 17:41:17 +0000
Message-ID: <327382.c2245856527@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2245856527
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order ananicy-cpp to function, make sure that kernelparams "debugfs=off" is not set.
