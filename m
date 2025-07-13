From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-ddns: init package and module
Date: Sun, 13 Jul 2025 21:24:46 +0000
Message-ID: <422757.r3014315656@nixpkgs.nixlore.dev>
In-Reply-To: <422757@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757#pullrequestreview-3014315656
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, seeing that you @jason-m are the author and submitter, could you explain a bit why you deem this package relevant for nixpkgs? i.e. is there any evidence of an existing user base or so?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package contains a few questions to consider in order to tell whether a given package is a good addition to nixpkgs. 
If it's mostly used by you and maybe a handful of other people so far, it might be best to start with a flake outside nixpkgs?
