From: "edouard-lopez" <edouard-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fishPlugins.pure
Date: Tue, 20 May 2025 14:45:19 +0000
Message-ID: <393104.c2894701883@nixpkgs.nixlore.dev>
In-Reply-To: <393104@nixpkgs.nixlore.dev>
References: <393104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393104#issuecomment-2894701883
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was cause by a bug in Fish itself. They [fixed it ](https://github.com/fish-shell/fish-shell/issues/11503#event-17731547635). 

Don't know ~when it going to be release and~ how this behave with my workaround. I will keep an eye on the release of `4.0.3` that will deliver the fix
