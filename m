From: "scientiac" <scientiac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haylxon: init at 1.0.0
Date: Sat, 20 Jul 2024 13:48:37 +0000
Message-ID: <328651.rc1685439777@nixpkgs.nixlore.dev>
In-Reply-To: <328651.rc1685432032@nixpkgs.nixlore.dev>
References: <328651@nixpkgs.nixlore.dev> <328651.rc1685432032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328651#discussion_r1685439777
X-GitHub-Login: scientiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxn/package.nix b/pkgs/by-name/hx/hxn/package.nix

Changing pname to haxylon will result in failure because the package is called hxn on crate.io. So, hxn will be the pname not haxylon.
