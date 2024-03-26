From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git: remove
Date: Tue, 26 Mar 2024 05:57:53 +0000
Message-ID: <269994.c2019464626@nixpkgs.nixlore.dev>
In-Reply-To: <269994@nixpkgs.nixlore.dev>
References: <269994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269994#issuecomment-2019464626
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably shouldn't kill `llvmPackages_git`. Since LLVM 17, I've been using it as a template for the next LLVM version. Once 18 is merged, I plan on trying to keep `llvmPackages_git` more up to date and I even am aiming to make everything common.
