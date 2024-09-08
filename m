From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ignite: refactor
Date: Sun, 08 Sep 2024 00:48:20 +0000
Message-ID: <334523.c2336498618@nixpkgs.nixlore.dev>
In-Reply-To: <334523@nixpkgs.nixlore.dev>
References: <334523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334523#issuecomment-2336498618
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm able to reproduce the [darwin ofborg failure](https://logs.ofborg.org/?key=nixos/nixpkgs.334523&attempt_id=ae266e41-ba4d-4b0d-bb2a-0032dea9c77d), which [is introduce in this pr](https://hydra.nixos.org/build/270971412). Any ideas?

I don't have a Darwin machine to investigate, but it seems likely this issue was present before and exposed by the added `pythonImportsCheck`. A few other packages (finetuning-scheduler, tensordict, torchsnapshot) are marked broken on Darwin for exactly the same reason, but I have no idea why.
