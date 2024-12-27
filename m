From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 15:39:19 +0000
Message-ID: <365057.c2563811862@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563811862
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want this PR to have mass rebuilds on Darwin but none on Linux? Also, I'm not familiar with how Darwin does things so changing out `toolchain` to use `llvm` will break a lot of things. To me, that feels out of the scope of this PR. My intentions with this PR was to just get started with adding the new attributes. In it's current state, it reflects how upstream operates. The only rebuild right now is just the manual which usually happens.
