From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia_x11_latest
Date: Mon, 05 Feb 2024 08:58:10 +0000
Message-ID: <286313.c1926499746@nixpkgs.nixlore.dev>
In-Reply-To: <286313@nixpkgs.nixlore.dev>
References: <286313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286313#issuecomment-1926499746
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use a local instance of nixpkgs and manually cherry pick commits in #286058,
or *temporally* use my fork of nixpkgs/nixos-unstable as remote for now if you are lazy.

https://github.com/Guanran928/nixpkgs/commits/nixos-unstable/

(Maybe you can also add the patch in your NixOS configuration, but idk how to do it)
