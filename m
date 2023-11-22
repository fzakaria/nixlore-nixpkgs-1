From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: ignore implicit int warnings
Date: Wed, 22 Nov 2023 01:04:29 +0000
Message-ID: <269034.c1821930164@nixpkgs.nixlore.dev>
In-Reply-To: <269034@nixpkgs.nixlore.dev>
References: <269034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269034#issuecomment-1821930164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] this is fixed -- ready to be merged.

- build no longer fails when compiling the configuration programs but x64-darwin [fails](https://logs.ofborg.org/?attempt_id=e29e4369-337d-4674-8987-d9221160b4c1&key=nixos%2Fnixpkgs.269034) in post-installation fixup.
- aarch64-darwin is [fixed](https://logs.ofborg.org/?attempt_id=439fde8d-3835-4904-93bb-630a7940e9a8&key=nixos%2Fnixpkgs.269034)
