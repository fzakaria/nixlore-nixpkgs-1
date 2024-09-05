From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Thu, 05 Sep 2024 14:46:05 +0000
Message-ID: <339619.c2331896504@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2331896504
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge OpenCV’s CMake configuration files require consumers to use the exact same version of CUDA packages. Is that something I should patch out, or should I make consumers use the same version?

I’m more a fan of patching it out given you could have multiple packages in a closure, each of which tries to mandate a global CUDA version. Thoughts?
