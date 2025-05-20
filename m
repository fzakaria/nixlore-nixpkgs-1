From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Tue, 20 May 2025 16:01:17 +0000
Message-ID: <408460.c2895034459@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2895034459
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `smlfut` failures will go away when https://github.com/NixOS/nixpkgs/pull/408459 is merged. I have not investigated the other failures yet, but it is possible that they are simply incompatible with the new version of MLton. Should I in that case modify those derivations to continue using `mlton20210117`?
