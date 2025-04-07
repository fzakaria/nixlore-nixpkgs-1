From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picolibc: init at 1.8.9
Date: Mon, 07 Apr 2025 01:28:17 +0000
Message-ID: <395318.c2781810741@nixpkgs.nixlore.dev>
In-Reply-To: <395318@nixpkgs.nixlore.dev>
References: <395318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395318#issuecomment-2781810741
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an equivalent to `hello` for embedded environments? Because it doesn't build with `pkgsCross.arm-embedded.hello`. I tried to do it for just the x86 linux and haven't been able to figure out how to wire it up yet.
