From: "zeroware" <zeroware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virglrenderer with video hardware decoding
Date: Tue, 02 Apr 2024 14:45:16 +0000
Message-ID: <300897.c2032239127@nixpkgs.nixlore.dev>
In-Reply-To: <300897@nixpkgs.nixlore.dev>
References: <300897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300897#issuecomment-2032239127
X-GitHub-Login: zeroware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think qemu is missing some things to support video acceleration with virgl :

https://gitlab.com/qemu-project/qemu/-/issues/2196
