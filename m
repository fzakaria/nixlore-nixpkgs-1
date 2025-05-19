From: "edouard-lopez" <edouard-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fishPlugins.pure
Date: Mon, 19 May 2025 18:29:55 +0000
Message-ID: <393104.c2891936632@nixpkgs.nixlore.dev>
In-Reply-To: <393104@nixpkgs.nixlore.dev>
References: <393104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393104#issuecomment-2891936632
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have [a fix for this issue](https://github.com/pure-fish/pure/pull/365). Could you provide your feedback ?

The CI uses a [`nixos/nix:2.17.0` docker image](nixos/nix:2.17.0) with the [stable package](https://github.com/pure-fish/pure/blob/da50c14c98bd28183e3b902d52181cb75df61fb7/docker/nix.Dockerfile#L32) to run the tests, so it's still failing there. I would be glad if you can help me improve the docker image 😍 

BTW, the homepage of the project is incorrect, ~I'm creating~ created PR https://github.com/NixOS/nixpkgs/pull/408822
