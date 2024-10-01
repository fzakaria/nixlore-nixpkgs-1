From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_3.67_=E2=86=92_5.2.11,_move_to_by-name,_?= =?utf-8?q?add_luftmensch-luftmensch_to_maintainers?=
Date: Tue, 01 Oct 2024 20:38:26 +0000
Message-ID: <345606.c2387029365@nixpkgs.nixlore.dev>
In-Reply-To: <345606@nixpkgs.nixlore.dev>
References: <345606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345606#issuecomment-2387029365
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the OPENSSL_ROOT_DIR was the problem for the darwin build. I've also tested this about an hour ago and the build worked as expected on a x86_darwin machine.
