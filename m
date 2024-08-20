From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luvit-meta: init at 2024-01-20
Date: Tue, 20 Aug 2024 22:44:51 +0000
Message-ID: <331008.c2299884792@nixpkgs.nixlore.dev>
In-Reply-To: <331008@nixpkgs.nixlore.dev>
References: <331008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331008#issuecomment-2299884792
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua code seems to load correctly when its pushed on to the vim rtp. That said, I don't know if it's better organized in nixpkgs along with other lua packages rather than under `vimPlugins` namespace.
