From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqglviewer: fix on darwin + add to qt6Packages
Date: Mon, 02 Dec 2024 14:10:17 +0000
Message-ID: <348549.c2511647864@nixpkgs.nixlore.dev>
In-Reply-To: <348549@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549#issuecomment-2511647864
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying individual Darwin frameworks is no longer necessary as of 24.11. By default, Darwin provides an SDK with all that you should need. If your package needs a newer version, you can add that SDK as a package. See https://nixos.org/manual/nixpkgs/stable/#sec-darwin for details.
