From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prisma-engines_5.12.1_=E2=86=92_5.14.0?=
Date: Sat, 25 May 2024 16:06:11 +0000
Message-ID: <314615.c2131318767@nixpkgs.nixlore.dev>
In-Reply-To: <314615@nixpkgs.nixlore.dev>
References: <314615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314615#issuecomment-2131318767
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks for the info.

For now I'm using this awesome flake: https://github.com/VanCoding/nix-prisma-utils, it's a real life-saver. It fetches the pre-built binaries from upstream that matches with your `package-lock.json` and patches them for Nix. The only downside is that you need to manually update the hashes.
