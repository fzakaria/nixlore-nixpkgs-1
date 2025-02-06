From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzbench: 1.8.1 -> 2.0.1
Date: Thu, 06 Feb 2025 06:24:00 +0000
Message-ID: <378109.c2638944085@nixpkgs.nixlore.dev>
In-Reply-To: <378109@nixpkgs.nixlore.dev>
References: <378109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378109#issuecomment-2638944085
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version of lzbench in nixpkgs has been failing in hydra:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.lzbench.x86_64-linux

this version bump PR seems to resolve it
