From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Fri, 07 Mar 2025 18:06:53 +0000
Message-ID: <386768.c2707084475@nixpkgs.nixlore.dev>
In-Reply-To: <386768@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#issuecomment-2707084475
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could try setting `dontUseCargoParallelTests = true;` (https://nixos.org/manual/nixpkgs/stable/#setting-test-threads)
