From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Wed, 03 Apr 2024 22:21:11 +0000
Message-ID: <301260.c2035705352@nixpkgs.nixlore.dev>
In-Reply-To: <301260@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#issuecomment-2035705352
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And how about if we expose either `pkgs.linux-kernel-scripts.<extract-ikconfig|extract-vmlinux>` or `pkgs.linux_$VERSION.scripts.<extract...>`?

I guess it's fine.  (The unversioned form — I think having it versioned would definitely be overkill.)
