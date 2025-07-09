From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nagstamon: add missing dependency and add myself as maintainer
Date: Wed, 09 Jul 2025 18:21:23 +0000
Message-ID: <423811.c3053589072@nixpkgs.nixlore.dev>
In-Reply-To: <423811@nixpkgs.nixlore.dev>
References: <423811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423811#issuecomment-3053589072
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @Videl 

Remove `build-system = with python3Packages; [ setuptools ];` is not necessary please leave this.
For the rest it's OK for me.

Best Regards
