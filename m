From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ranger-nvim: init at 2024-02-09
Date: Fri, 23 Aug 2024 10:30:47 +0000
Message-ID: <305738.c2306798801@nixpkgs.nixlore.dev>
In-Reply-To: <305738@nixpkgs.nixlore.dev>
References: <305738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305738#issuecomment-2306798801
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works even when the ranger is not installed on the system.

ranger.nvim doesn't need ranger to work: what is this plugin xD ?! anyway vimPlugins are kind of best effort, we dont want to constrain too much the usage (if you want to use apt's ranger with the nixpkgs vimPlugins.ranger-nvim for instance) so fine by me
