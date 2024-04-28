From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Sun, 28 Apr 2024 14:27:43 +0000
Message-ID: <305920.c2081504612@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2081504612
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig Oh sorry if I made it sound complex. After #298388 is merged, I just need to add a another patch to extend ISA compatibility (which I've already written a month ago) and remove a postPatch in clr. Then we should be good for testing ;)

For now I've rebased this branch onto #298388 for testing purposes. Will rebase against master once #298388 is merged.
