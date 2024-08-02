From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:59:56 +0000
Message-ID: <330917.c2265464957@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265464957
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, given the increase in config complexity by adding the RCU changes and the [discussion with the CachyOS devs](https://github.com/CachyOS/linux-cachyos/discussions/273#discussioncomment-10191043), I think for now we can leave out changes that are not applied by the PKGBUILD. I would like to add a better system for generating the config later.
