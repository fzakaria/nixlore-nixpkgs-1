From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.6 -> 2.14.0
Date: Mon, 31 Mar 2025 16:00:16 +0000
Message-ID: <394517.c2766682801@nixpkgs.nixlore.dev>
In-Reply-To: <394517@nixpkgs.nixlore.dev>
References: <394517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394517#issuecomment-2766682801
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reportedly, some packages are broken by this: [gitlab.gnome.org/GNOME/libxml2/-/issues/886](https://gitlab.gnome.org/GNOME/libxml2/-/issues/886)
> 
> Though perhaps our libxkbcommon version is too old to be affected.

actually, It fixed by https://github.com/xkbcommon/libxkbcommon/pull/693
