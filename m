From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Thu, 19 Dec 2024 00:39:08 +0000
Message-ID: <349725.c2552535991@nixpkgs.nixlore.dev>
In-Reply-To: <349725@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#issuecomment-2552535991
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the OfBorg build result, `modern-cpp-kafka` fails to build on x86_64-darwin after this change because it `Could not find library for librdkafka!`

https://logs.ofborg.org/?key=nixos/nixpkgs.349725&attempt_id=12d83778-3bc8-41f5-84ad-e2dd39306b01
