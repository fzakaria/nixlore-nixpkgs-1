From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Drop buildLlvmTools from llvm package derivations
Date: Mon, 02 Dec 2024 17:47:31 +0000
Message-ID: <359967.c2512273247@nixpkgs.nixlore.dev>
In-Reply-To: <359967@nixpkgs.nixlore.dev>
References: <359967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359967#issuecomment-2512273247
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It doesn't look like the non LLVM packages would be able to build llvm-tblgen due to a lack of a build->build CC.

Great point. Abandoning this one for now, will see if the alternative is plausible or not.
