From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Wed, 16 Jul 2025 08:44:20 +0000
Message-ID: <425328.c3077578772@nixpkgs.nixlore.dev>
In-Reply-To: <425328@nixpkgs.nixlore.dev>
References: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3077578772
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue - interestingly, the same nixos config builds on my nvidia-based workstation but fails to build on my amd-based laptop (both amd cpus).

It seems to work when using only stable versions of Jetbrains IDEs.
