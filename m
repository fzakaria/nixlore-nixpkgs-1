From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torchWithCuda: lazy loading nvrtc
Date: Fri, 29 Mar 2024 23:59:45 +0000
Message-ID: <296179.c2027831014@nixpkgs.nixlore.dev>
In-Reply-To: <296179@nixpkgs.nixlore.dev>
References: <296179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296179#issuecomment-2027831014
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am facing the same issue when using transformers, thanks for looking into this !

You can already use the version in the PR: I just need to rewrite because I broke some jetson-related stuff. Alternatively, the overlay in https://github.com/SomeoneSerge/dust3r.nix/commit/8715f78a6f875fa5a1795da8f56e05fe2b2811d6 should work too
