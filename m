From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Wed, 19 Mar 2025 15:44:33 +0000
Message-ID: <385497.c2737134079@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2737134079
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently busy, but if anyone's interested, someone please test kmscon revision 61236ed39762cd03f2ea8c112b2cc9951a6e982d (make an overlay and override the source code revision to be pulled in the derivation, compilation takes 1 minute or two.) to see if monitor refactoring solves it (I very much doubt so that it'll do, but who knows).
