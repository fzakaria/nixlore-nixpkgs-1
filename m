From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Sat, 25 May 2024 07:31:05 +0000
Message-ID: <305316.c2131056194@nixpkgs.nixlore.dev>
In-Reply-To: <305316@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#issuecomment-2131056194
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not exactly keen on the idea on wildly patching our packets on nix with fixes that are available upstream already and will soon be part of a release. Imo there is three options:
- just release 0.16.0 as-is, and bump it once the next xonsh version releases
- wait for the next xonsh release (though this would push this PR back even further...)
- use `unstable-2024-05-23` version and pull raw git source instead of tagged/released version
