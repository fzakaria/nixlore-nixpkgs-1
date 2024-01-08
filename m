From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade replaces sqlite 3.43.2 with sqlite-20190813-git with missing sqlite3 binary
Date: Mon, 08 Jan 2024 02:05:15 +0000
Message-ID: <277571.c1880295690@nixpkgs.nixlore.dev>
In-Reply-To: <277571@nixpkgs.nixlore.dev>
References: <277571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277571#issuecomment-1880295690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, nix profile should track the variable and not pname.
