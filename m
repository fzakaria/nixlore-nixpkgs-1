From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexttrace: fix darwin build by adding -checklinkname=0 flag
Date: Sat, 31 May 2025 04:36:09 +0000
Message-ID: <402975.c2924248911@nixpkgs.nixlore.dev>
In-Reply-To: <402975@nixpkgs.nixlore.dev>
References: <402975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402975#issuecomment-2924248911
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also remove the unused `stdenv` here passingly

https://github.com/xxxbrian/nixpkgs/blob/bfe7ac1ec9cf82aea57889fc770a4039a94586d9/pkgs/by-name/ne/nexttrace/package.nix#L5
