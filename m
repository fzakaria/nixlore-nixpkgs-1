From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts broken for some applications
Date: Mon, 02 Sep 2024 17:51:38 +0000
Message-ID: <338933.c2325151515@nixpkgs.nixlore.dev>
In-Reply-To: <338933@nixpkgs.nixlore.dev>
References: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933#issuecomment-2325151515
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry about that. I usually run a nixpkgs-review on my PRs, especially of this magnitude but It's been some time so I dont remember the details.
I confess I missed that pkgs/development/libraries/fontconfig/default.nix was calling ./make-fonts-conf.xsl directly instead of `makeFontsConf`. If it stays like this, I fear a similar issue rises again: it should use the function.
Thanks for providing fixes to the issue.
