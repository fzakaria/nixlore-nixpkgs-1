From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Wed, 23 Apr 2025 05:41:11 +0000
Message-ID: <400028.c2823123578@nixpkgs.nixlore.dev>
In-Reply-To: <400028@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#issuecomment-2823123578
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks rustup on darwin: https://hydra.nixos.org/job/nixpkgs/trunk/rustup.aarch64-darwin

Looks like cURL is still needed there according to the logs?
