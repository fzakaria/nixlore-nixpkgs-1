From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Sat, 10 May 2025 07:22:54 +0000
Message-ID: <403985.c2868573751@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2868573751
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone just PR disabling CONFIG_OF on those old kernels, it does nothing on x86 anyway.
