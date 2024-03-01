From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.2.2 -> 0.3.0
Date: Fri, 01 Mar 2024 14:16:14 +0000
Message-ID: <292359.c1973283189@nixpkgs.nixlore.dev>
In-Reply-To: <292359@nixpkgs.nixlore.dev>
References: <292359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292359#issuecomment-1973283189
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included the changelog in the commit message. Also I looked into nbqa and it was failing to build as the test_ruff_check was failing as ruff 0.3.0 deprecated `ruff <path>`. I added this test to the disabledTests section and opened an issue upstream. The nbqa package now builds for me. @l0b0 can you please confirm this changes to your package work and are okay. Probably the other packages failing to build for similar reasons. How to deal with them? I will later look into them and try to find fixes for them. If someone else wants to do that feels free to look into it and comment the failing parts/fixes here and I will include them ins this PR. Should fixing this packages happen inside this PR or should a dedicated PR be opened for each?
