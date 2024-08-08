From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 02:42:06 +0000
Message-ID: <324911.c2274841538@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274841538
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gawk` itself is fine, I believe. I wanted to avoid `perl` because eventually the goal is to switch to perl-less NixOS systems, that's why there's so much work on slowly deprecating the perl scripts for building users, rebuilding the system or activating NixOS.

Also, if you're willing, I'd appreciate a review on the module options and Nix configuration implementation. So far, only the boot part of this PR was reviewed, and this is my very first module, so there's bound to be mistakes.
