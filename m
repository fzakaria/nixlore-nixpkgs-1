From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fioctl: 0.38 -> 0.40
Date: Thu, 28 Dec 2023 16:24:56 +0000
Message-ID: <274324.c1871319198@nixpkgs.nixlore.dev>
In-Reply-To: <274324@nixpkgs.nixlore.dev>
References: <274324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274324#issuecomment-1871319198
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what was the failure @NickCao ?

It's `fioctl.tests.version` which tries to access the network. Well it may not block this PR.
