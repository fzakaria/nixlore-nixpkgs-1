From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Thu, 13 Mar 2025 15:00:43 +0000
Message-ID: <349725.c2721576101@nixpkgs.nixlore.dev>
In-Reply-To: <349725@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#issuecomment-2721576101
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for being so patient. As I don't have access to a Mac builder, I'll merge this PR as soon as OfBorg builds the packages.

(`rdkafka` currently builds on [`x86_64-darwin`](https://hydra.nixos.org/job/nixpkgs/trunk/rdkafka.x86_64-darwin) and [`aarch64-darwin`](https://hydra.nixos.org/job/nixpkgs/trunk/rdkafka.aarch64-darwin) according to the), and I hope it would continue to build on Darwin.)
