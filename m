From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add libedit
Date: Sat, 30 Mar 2024 11:26:34 +0000
Message-ID: <300157.c2028019464@nixpkgs.nixlore.dev>
In-Reply-To: <300157@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157#issuecomment-2028019464
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure if this is also good for versions of llvm less than 12; I stopped at 12 since that's where it starts getting quite frankly really old.

there is only one consumer of LLVM9 so seems fine to ignore it. However, LLVM18 and git exists.
