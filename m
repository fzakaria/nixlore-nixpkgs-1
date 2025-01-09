From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 22:11:53 +0000
Message-ID: <372216.c2581338980@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581338980
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm only seeing `programs.nautilus-open-any-terminal.enable` and `programs.virt-manager.enable` settings that would add a dconf file database to `user` profile in NixOS modules

Are you setting `programs.dconf.profiles.user.databases` manually @eclairevoyant?
