From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Fri, 03 Jan 2025 19:59:41 +0000
Message-ID: <369441.c2569747091@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2569747091
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could perhaps try `security.wrappers.fusermount = lib.mkForce { }`. If that doesn't work you could add an enable option to the submodule and filter based on it.
