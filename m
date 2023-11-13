From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.2.2 -> 1.2.4, singularity-ce: 3.11.4 -> 4.0.1
Date: Mon, 13 Nov 2023 02:41:01 +0000
Message-ID: <266628.c1807391538@nixpkgs.nixlore.dev>
In-Reply-To: <266628@nixpkgs.nixlore.dev>
References: <266628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266628#issuecomment-1807391538
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested running the images built as `apptainer.passthru.tests.image-hello-cowsay` and `singularity.passthru.tests.image-hello-cowsay`. LGTM!

BTW, could someone also help me take a look at #250949? I think that one is also ready.
