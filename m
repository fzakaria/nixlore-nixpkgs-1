From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no way to let nixpkgs.buildPackages.fetchurl which is curl to use proxy
Date: Thu, 26 Dec 2024 12:14:21 +0000
Message-ID: <368285.c2562596202@nixpkgs.nixlore.dev>
In-Reply-To: <368285@nixpkgs.nixlore.dev>
References: <368285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368285#issuecomment-2562596202
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a real issue that while `https_proxy` search in Nix Manual on the webpage does find `nix.conf` section, simply `proxy` doesn't (as «proxy» in «https_proxy» is not considered a separate word)! And you are right that the lack of a single page listing all network purposes and proxy configuration rules for them is unfortunate.
