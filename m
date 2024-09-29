From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix-store-core_0_8_0_0: fix build
Date: Sun, 29 Sep 2024 03:54:11 +0000
Message-ID: <344806.c2381095437@nixpkgs.nixlore.dev>
In-Reply-To: <344806@nixpkgs.nixlore.dev>
References: <344806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344806#issuecomment-2381095437
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar can you take a look? this is necessary to update the version of hnix-store-core in cachix (https://github.com/cachix/cachix/pull/665) which fixes https://github.com/cachix/cachix/issues/664
