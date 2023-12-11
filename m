From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Mon, 11 Dec 2023 13:43:33 +0000
Message-ID: <273241.c1850106003@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-1850106003
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `nixpkgs-review` does not like that flag, nor do any of the binaries provided by sysbox.

ah, forgot to mention, sysbox meant to be use to with docker, so the `--runtime=sysbox` is meant to be use with `docker run` etc
