From: "imvaskel" <imvaskel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/soteria: does not work as polkit auth agent
Date: Fri, 07 Feb 2025 19:09:26 +0000
Message-ID: <379104.c2643784694@nixpkgs.nixlore.dev>
In-Reply-To: <379104@nixpkgs.nixlore.dev>
References: <379104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379104#issuecomment-2643784694
X-GitHub-Login: imvaskel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed in v0.1.2 of Soteria. I've pushed a release for the fix and stylesheet support and once merged into nixpkgs, it should work fine. Note that this reintroduces the requirement for the desktop environment variables to be imported into systemd.
