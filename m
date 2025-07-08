From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 08 Jul 2025 11:34:00 +0000
Message-ID: <421352.c3048535728@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#issuecomment-3048535728
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured it out. When replacing the paths into the qml and python files they get recognized by nix as part of the closure, even with no binary present. 

@acid-bong What do you think, is this better?

/e: fixed formatting again. Is there a way to configure alejandra to format like nix fmt in vscode? would save me some headaches ^^'
