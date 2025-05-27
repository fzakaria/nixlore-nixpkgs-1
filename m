From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Tue, 27 May 2025 11:50:28 +0000
Message-ID: <401840.rc2108980830@nixpkgs.nixlore.dev>
In-Reply-To: <401840.rc2108705632@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev> <401840.rc2108705632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#discussion_r2108980830
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix

Yeah, at some point I will do that. I thought you mentioned that in the past but related to the work of properly handling closures, and taking advantage of that refactor to also change to a proper language to do all this logic, but we may as well change that beforehand... I might allot some time to give it a try, but it's not super pressing for me right now to be honest.
