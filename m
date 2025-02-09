From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix build
Date: Sun, 09 Feb 2025 21:36:59 +0000
Message-ID: <380729.r2604463701@nixpkgs.nixlore.dev>
In-Reply-To: <380729@nixpkgs.nixlore.dev>
References: <380729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380729#pullrequestreview-2604463701
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by building pkgsCross.riscv64.bpftools on x86_64-linux and pkgs.bpftools on riscv64-linux (cherry-picked 23221bbf26dea7691134a59c991dd825a66ffe32 and b86432cf5fe4736af60ca9d21afe83f5c55e6a8c on top of a79cfe0ebd24952b580b1cf08cd906354996d547)

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
