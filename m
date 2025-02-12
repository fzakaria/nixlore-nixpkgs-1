From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lzextras: init at 0.1.19
Date: Wed, 12 Feb 2025 14:11:33 +0000
Message-ID: <381371.c2653825496@nixpkgs.nixlore.dev>
In-Reply-To: <381371@nixpkgs.nixlore.dev>
References: <381371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381371#issuecomment-2653825496
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get that but it doesn't do it for updates so I was surprised still. Anyway, is there any problems with the PR I should fix?

Because lua package updates do not change any files under `pkgs/applications/editors/vim/`.
