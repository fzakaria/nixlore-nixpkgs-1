From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 16:11:14 +0000
Message-ID: <383645.c2671965947@nixpkgs.nixlore.dev>
In-Reply-To: <383645@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#issuecomment-2671965947
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [--config-file](https://ghostty.org/docs/config#splitting-into-multiple-files) doesn't work?

Oh, wow, good idea!

> you can't override it later from a config file.

Why do you want to do that? If you want to use a config file, then don't use this module.
> Configuring Ghostty to this level should be left to things like Home Manager (which already has a module for configuring Ghostty) or any other solution that manages user-specific settings.

Can we stop mentioning a poor maintained third-party solution in a nixpkgs PR?
