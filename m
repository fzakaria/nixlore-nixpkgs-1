From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_19: 19.1.1 -> 19.1.3
Date: Wed, 06 Nov 2024 06:52:28 +0000
Message-ID: <352781.c2458844057@nixpkgs.nixlore.dev>
In-Reply-To: <352781@nixpkgs.nixlore.dev>
References: <352781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352781#issuecomment-2458844057
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added patch from https://github.com/llvm/llvm-project/commit/5909979869edca359bcbca74042c2939d900680e which fixes the bolt darwin build (currently broken on master)
https://hydra.nixos.org/job/nixpkgs/trunk/llvmPackages_19.bolt.x86_64-darwin
