From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Tue, 07 Jan 2025 14:03:42 +0000
Message-ID: <370258.c2575370346@nixpkgs.nixlore.dev>
In-Reply-To: <370258@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#issuecomment-2575370346
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

envoy.passthru.tests on x86_64-linux
/nix/store/r6f3jgzbc6a6x46vlccc0hnswgkvdxyh-vm-test-run-envoy
/nix/store/n6s4b4a769w97vnwwvbchm1pjafcsilh-vm-test-run-pomerium

I'm inclined to merge this. It sounds like there are still some improvements to be added, but given that this works on x86 and is a security release, it seems wise to get this moving. Thoughts?
