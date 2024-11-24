From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] element-desktop: 1.11.85 -> 1.11.86
Date: Sun, 24 Nov 2024 13:10:31 +0000
Message-ID: <358553.c2495991900@nixpkgs.nixlore.dev>
In-Reply-To: <358553@nixpkgs.nixlore.dev>
References: <358553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358553#issuecomment-2495991900
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What Linux kernel are you running? I read something about a kernel bug.
> 
> 6.6.57. (IIRC, the default linux on NixOS 24.05.)

Likely due to this one: https://github.com/nodejs/node/issues/55587
