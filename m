From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser qute-keepassxc doesn't work when launch from .desktop
Date: Mon, 12 Feb 2024 11:18:16 +0000
Message-ID: <288110.c1938483307@nixpkgs.nixlore.dev>
In-Reply-To: <288110@nixpkgs.nixlore.dev>
References: <288110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288110#issuecomment-1938483307
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the issues, problem was sddm didn't load my custom gpg path variable.

Fixed by adding `xsession.enable = true;` to home.nix
