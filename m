From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 04:34:49 +0000
Message-ID: <418310.rc2158021941@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2158021941
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/dict-updater.nix b/pkgs/by-name/ri/rime-wanxiang/dict-updater.nix

A parameter can be setup to disable the build of the updater, in case that the user refuses the introduction of extra executables.
