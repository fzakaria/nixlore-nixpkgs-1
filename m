From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: 0.2.20230523-092610 -> 0.2.20231113-145254
Date: Thu, 16 Nov 2023 15:49:36 +0000
Message-ID: <267807.c1814729251@nixpkgs.nixlore.dev>
In-Reply-To: <267807@nixpkgs.nixlore.dev>
References: <267807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267807#issuecomment-1814729251
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like the Darwin build failed. Do you want to try adding `CoreGraphics`, `Foundation`, etc and seeing if it works? I also have an M1 Mac I can test it on and write a patch for, too.
