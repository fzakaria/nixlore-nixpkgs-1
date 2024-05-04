From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell /tmp/ directories deleted while still in use
Date: Sat, 04 May 2024 04:41:23 +0000
Message-ID: <299272.c2094008416@nixpkgs.nixlore.dev>
In-Reply-To: <299272@nixpkgs.nixlore.dev>
References: <299272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299272#issuecomment-2094008416
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the correct way to keep tempfiles from being deleted is to periodically bump their mtime

then nix-shell should do that?
