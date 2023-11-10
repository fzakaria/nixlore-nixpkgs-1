From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Zero_Hydra_Failures?=
Date: Fri, 10 Nov 2023 10:29:14 +0000
Message-ID: <265948.c1805470385@nixpkgs.nixlore.dev>
In-Reply-To: <265948@nixpkgs.nixlore.dev>
References: <265948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265948#issuecomment-1805470385
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what to do about abandoned upstream packages? eg: [livestream](https://github.com/streamlink/streamlink) was abandoned -- there is a maintained fork, [streamlink](https://github.com/streamlink/streamlink), which is in nixpkgs. how to mark the livestream and livestream-curses packages for removal.
> 
> they are fixable, but fixing abandoned packages seems to just bring in more trouble and makes reviews harder.
> 
> apologies is this is not the correct forum to post questions.

These but with different throw messages

For python modules https://github.com/NixOS/nixpkgs/commit/afb1afc55ef92f81c1b1a2f10fc3fe6bfa1b9129

For top-level packages https://github.com/NixOS/nixpkgs/commit/44c3048f284b34a5d1452e2c2af4d073d8b915b5
