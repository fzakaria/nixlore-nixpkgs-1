From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nagstamon: add missing dependency and add myself as maintainer
Date: Thu, 10 Jul 2025 09:54:26 +0000
Message-ID: <423811.c3056669498@nixpkgs.nixlore.dev>
In-Reply-To: <423811@nixpkgs.nixlore.dev>
References: <423811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423811#issuecomment-3056669498
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @liberodark,

> Hi, @Videl
> 
> Remove `build-system = with python3Packages; [ setuptools ];` is not necessary please leave this. For the rest it's OK for me.

Thanks for the feedback! I figured since it wasn't necessary I removed it :p. I brought it back in the PR.
