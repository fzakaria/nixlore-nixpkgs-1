From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.2.2 -> 1.2.4, singularity-ce: 3.11.4 -> 4.0.1
Date: Fri, 10 Nov 2023 18:30:04 +0000
Message-ID: <266628.c1806223008@nixpkgs.nixlore.dev>
In-Reply-To: <266628@nixpkgs.nixlore.dev>
References: <266628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266628#issuecomment-1806223008
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test the image-running functionality this weekends. (Apptainer doesn't build on NixOnDroid, and I need my laptop to test it.)

The test case already cover the image building. The binary is proved to build images once the `passthru.tests.image-hello-cowsay` package test has passed.
