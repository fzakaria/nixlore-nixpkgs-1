From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: pin golang
Date: Sun, 29 Oct 2023 09:51:53 +0000
Message-ID: <264136.c1784051469@nixpkgs.nixlore.dev>
In-Reply-To: <264136@nixpkgs.nixlore.dev>
References: <264136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264136#issuecomment-1784051469
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_@flokli indeed you are right !_

need to check 
nix-build -A talosctl.goModules --check
