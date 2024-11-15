From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.0 -> 1.9.1, build from source
Date: Fri, 15 Nov 2024 16:29:32 +0000
Message-ID: <352329.c2479376006@nixpkgs.nixlore.dev>
In-Reply-To: <352329@nixpkgs.nixlore.dev>
References: <352329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352329#issuecomment-2479376006
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested `firecracker` with `/dev/kvm`, and it works with the example in [getting-started](https://github.com/firecracker-microvm/firecracker/blob/main/docs/getting-started.md). I will test against `jailer` and others when I have time.

I did some work on `passthru.updateScript` previously on another package so I think I can do that in the future.
