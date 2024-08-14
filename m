From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_28: 1.28.11+k3s2 -> 1.28.12+k3s1
Date: Wed, 14 Aug 2024 20:28:16 +0000
Message-ID: <334630.c2289815708@nixpkgs.nixlore.dev>
In-Reply-To: <334630@nixpkgs.nixlore.dev>
References: <334630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334630#issuecomment-2289815708
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following tests are failing for me (x86_64):
- nix run .#k3s_1_28.passthru.tests.containerd-config.driver
- nix run .#k3s_1_28.passthru.tests.kubelet-config.driver
