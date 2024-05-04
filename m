From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sat, 04 May 2024 10:49:48 +0000
Message-ID: <306216.c2094117521@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#issuecomment-2094117521
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussions on matrix raised that maybe this .service file (and maybe the desktop file btw) should be proposed upstream. Maybe you can contribute a PR there with those files ?

Also, using pkgs.writeText instead of those echo would be a bit cleaner.
