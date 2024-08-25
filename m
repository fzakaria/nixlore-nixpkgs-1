From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: disable incompatible hardening options in cpu bit size cross
Date: Sun, 25 Aug 2024 04:11:02 +0000
Message-ID: <335023.c2308647103@nixpkgs.nixlore.dev>
In-Reply-To: <335023@nixpkgs.nixlore.dev>
References: <335023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335023#issuecomment-2308647103
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Would this let us drop some of the various `hardeningDisable = [ "zerocallusedregs" ]` instances that have popped up across the tree? (e.g. Rust, systemd)
