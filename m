From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] undbx: init at 0.22-unstable-2019-02-11
Date: Sun, 03 Mar 2024 15:20:50 +0000
Message-ID: <292944.c1975195335@nixpkgs.nixlore.dev>
In-Reply-To: <292944@nixpkgs.nixlore.dev>
References: <292944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292944#issuecomment-1975195335
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ` > substituteStream(): ERROR: Invalid command line argument: --replace-fail`
> 
> Strange... `--replace-fail` should be correct

It's only available on master, not release-23.11
