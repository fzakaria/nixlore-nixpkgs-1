From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Fri, 28 Jun 2024 12:32:51 +0000
Message-ID: <323083.c2196806713@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-2196806713
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Policy is usually that the alias points to the latest version.

> lua is not like other languages, they make breaking changes even on "minor" versions. 5.2 and 5.3 are practically different languages

Hmm, that would be an argument against having a `lua` alias pointing to the latest at all.

I agree `lua` pointing to an old version is confusing.
