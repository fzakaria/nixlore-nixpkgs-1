From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phase-cli: init at 1.18.6
Date: Tue, 07 Jan 2025 16:01:14 +0000
Message-ID: <370308.c2575656849@nixpkgs.nixlore.dev>
In-Reply-To: <370308@nixpkgs.nixlore.dev>
References: <370308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370308#issuecomment-2575656849
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @genga898 Thanks for taking this on, really appreciate it! Great job building it from source too. 🦾
> 
> Curious - any specific reason only the `x86_64-linux` is selected in the PR description as the target platform? I believe this PR should cover all the targets.

I tick the machine that I have used to package it, most of the time ofborg will build for all platforms and let me know if it doesn't work on any, you can test it out on a mac 
`nix build github:genga898/nixpkgs/cd464e4736d8be4c328273eb02a4997c951e59b5#phase-cli`
