From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 05:52:51 +0000
Message-ID: <411966.c2918381604@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#issuecomment-2918381604
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit I don't have much practical experience with alternate block sizes yet. I would like to experiment with that personally and see how it affects the database. I know it's very sensitive to the kind of data you work with, as well as the filesystem it runs on. Having this option in Nix will make such testing easy!
