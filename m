From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_texlive_2023_=E2=86=92_texlive_2024?=
Date: Sun, 27 Oct 2024 17:54:44 +0000
Message-ID: <350953.c2440117105@nixpkgs.nixlore.dev>
In-Reply-To: <350953@nixpkgs.nixlore.dev>
References: <350953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350953#issuecomment-2440117105
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have been very stubborn on this... TeX Live does not have releases, so I have been insisting on having frozen releases in Nixpkgs stable as opposed to a random daily snapshot.

Is there consensus on upgrading TeX Live to 2024 in time for 24.11? I can probably make the update quickly. I was able to build 2024.2 some time ago, it shouldn't be hard to port it to Nixpkgs.

PS: I was hoping to have `texlive` and `texliveUnstable`, or say `texlive2023` and `texlive = texlive2024`, but my plans have stalled (partly for personal reasons, partly because making `texlive` ergonomic is quite hard).
