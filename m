From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Use valid runstatedir for Darwin
Date: Mon, 01 Apr 2024 23:51:26 +0000
Message-ID: <300580.c2030808834@nixpkgs.nixlore.dev>
In-Reply-To: <300580@nixpkgs.nixlore.dev>
References: <300580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300580#issuecomment-2030808834
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR does not pass the CI check. I'd suggest having a (shallow) clone of Nixpkgs, applying the patch of this PR and trying `nix-build -A virt-manager`.
