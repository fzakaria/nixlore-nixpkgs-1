From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Mon, 23 Sep 2024 16:33:13 +0000
Message-ID: <336988.c2368798258@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2368798258
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @rnhmjoj :wave: 

awesome change, thanks for the work

is it a problem if we keep the `enablePrivSep` logic for the package (and change the default value, of course)? some people (like me) are using this package on systems which aren't nixos so dropping that logic might cause some problems, depending on their setup
