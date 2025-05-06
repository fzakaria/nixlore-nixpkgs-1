From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 06 May 2025 10:09:34 +0000
Message-ID: <402815.c2853998662@nixpkgs.nixlore.dev>
In-Reply-To: <402815@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#issuecomment-2853998662
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what I'm saying is, there isn't much value in flexibility here.  There probably won't be some users who want one set of plugins and other users who want a different set of plugins.  Everybody wants all the plugins because kdenlive is a toolbox and it's better to have more tools available.

So, maybe the ideal way to do this is to have a `kdenliveWithPlugins` package that has everything enabled, and a minimalist `kdenlive` package that has enough options to make `kdenliveWithPlugins` possible (and nobody is really expected to use plain `kdenlive`).
