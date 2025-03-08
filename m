From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Sat, 08 Mar 2025 14:17:27 +0000
Message-ID: <384207.c2708305857@nixpkgs.nixlore.dev>
In-Reply-To: <384207@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#issuecomment-2708305857
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result

Would you be OK to retry with the current version? `nix-build -A nixos-container -A nixos-container.passthru.tests` passes on x86_64 Linux now.
