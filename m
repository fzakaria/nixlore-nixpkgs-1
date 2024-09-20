From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] envoy: 1.30.5 -> 1.30.6
Date: Fri, 20 Sep 2024 13:03:50 +0000
Message-ID: <343121.c2363691349@nixpkgs.nixlore.dev>
In-Reply-To: <343121@nixpkgs.nixlore.dev>
References: <343121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343121#issuecomment-2363691349
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pomerium test depends on chromium to run, which is too large to build in time..

x86
```
❯ nix-build -A envoy.passthru.tests.envoy
/nix/store/42k1k6k90bxc6xqs0mxlpa05fcc9s5rv-vm-test-run-envoy
```
