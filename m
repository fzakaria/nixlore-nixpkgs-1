From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Mon, 13 Jan 2025 21:22:33 +0000
Message-ID: <373493.c2588243548@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2588243548
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really curious to me how a seemingly arch-specific difference (builds fine on hydra on aarch64-darwin as well) shows itself as failing to connect to a socket.

As i don't have access to a native x86_64-darwin machine and don't really know how to reproduce this otherwise I am not sure how to handle this best.

@konradmalik Could you try to disable that test and check manually whether running vms works outside the sandbox?
