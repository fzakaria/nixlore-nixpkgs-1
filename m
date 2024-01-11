From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fortran tight-binding ecosystem: enable static/dynamic builds depending on hostPlatform
Date: Thu, 11 Jan 2024 14:22:14 +0000
Message-ID: <280045.c1887286515@nixpkgs.nixlore.dev>
In-Reply-To: <280045@nixpkgs.nixlore.dev>
References: <280045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280045#issuecomment-1887286515
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the pkg-config files are now broken (double include paths, /nix/store/...//nix/store).
Either you revert back to single output or patch all pkg-config template files (e.g. https://github.com/NixOS/nixpkgs/pull/259737/files)
