From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Sat, 02 Mar 2024 12:50:49 +0000
Message-ID: <289587.c1974788983@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#issuecomment-1974788983
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need to add this for LLVM 16 as well until Darwin's default LLVM version has caught up, for the same reasons as in https://github.com/NixOS/nixpkgs/commit/ee9c2b7c6a141a054a8d451b777d0682b5af1751.
