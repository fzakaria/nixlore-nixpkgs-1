From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 11:21:16 +0000
Message-ID: <422909.c3041336585@nixpkgs.nixlore.dev>
In-Reply-To: <422909@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#issuecomment-3041336585
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line only creates an empty directory now:

https://github.com/NixOS/nixpkgs/blob/a967b2febf7620b44b13c64fb9eebfae31b222c7/pkgs/by-name/st/stalwart-mail/package.nix#L71

Safe bet would be to keep it for compatibility reasons, but practically it shouldn't be needed any longer.
