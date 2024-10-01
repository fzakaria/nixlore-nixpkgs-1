From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: Restrict test execution inside nixosTests for Linux devices
Date: Tue, 01 Oct 2024 20:45:49 +0000
Message-ID: <345722.c2387042173@nixpkgs.nixlore.dev>
In-Reply-To: <345722@nixpkgs.nixlore.dev>
References: <345722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345722#issuecomment-2387042173
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affects practically every package with a linked nixos test, can we find a solution for them all?

E.g. make nixos tests work on darwin, nothing stop us from running qemu there.
