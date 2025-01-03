From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: tweak, fix build
Date: Fri, 03 Jan 2025 23:08:56 +0000
Message-ID: <370663.c2569919613@nixpkgs.nixlore.dev>
In-Reply-To: <370663@nixpkgs.nixlore.dev>
References: <370663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370663#issuecomment-2569919613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this uses CUDA 11 which is [scheduled for removal from 25.05](https://github.com/NixOS/nixpkgs/pull/342112). It’s probably worth trying to bump it to CUDA 12 if there’s interest in keeping it working.
