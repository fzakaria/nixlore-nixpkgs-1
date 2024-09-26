From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libtorch
Date: Thu, 26 Sep 2024 15:14:18 +0000
Message-ID: <341931.c2377259891@nixpkgs.nixlore.dev>
In-Reply-To: <341931@nixpkgs.nixlore.dev>
References: <341931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341931#issuecomment-2377259891
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry I should have mentioned this earlier, but I found that there's a from-source build of pytorch at `python3Packages.pytorch`. you can for example use that as a library (on aarch64, for example) with the `python3Packages.pytorch.dev` output
