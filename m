From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addwater: init at 1.1.6
Date: Wed, 23 Oct 2024 14:14:27 +0000
Message-ID: <350254.c2432352919@nixpkgs.nixlore.dev>
In-Reply-To: <350254@nixpkgs.nixlore.dev>
References: <350254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350254#issuecomment-2432352919
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to turn it into a draft and pause development, since the settings dialog contains the AdwButtonRow object introduced in libadwaita 1.6 (currently in staging -> #333911). I think it makes sense to wait until libadwaita 1.6, i.e. Gnome 47, becomes part of the master branch.
