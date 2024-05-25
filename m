From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prisma-engines_5.12.1_=E2=86=92_5.14.0?=
Date: Sat, 25 May 2024 20:42:47 +0000
Message-ID: <314615.c2131434585@nixpkgs.nixlore.dev>
In-Reply-To: <314615@nixpkgs.nixlore.dev>
References: <314615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314615#issuecomment-2131434585
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/VanCoding/nix-prisma-utils is great, yes. In my opinion, this is actually a much better solution for typical development workflows involving Prisma than relying on prisma-engines from nixpkgs without any guarantees that it matches the version of Prisma you depend on in a specific project. The fact that it now exists is why I haven't felt too much pressure to refactor and update the packages here.

I also have a [work-in-progress proof of concept](https://github.com/prisma/prisma/pull/23672) of just supporting NixOS out of the box for local development in Prisma which would make using `prisma-engines` from nixpkgs only necessary if you were to package your own application with Nix.
