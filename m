From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spiped: remove broken chmod's from preStart
Date: Sat, 06 Jul 2024 05:19:12 +0000
Message-ID: <324540.c2211647840@nixpkgs.nixlore.dev>
In-Reply-To: <324540@nixpkgs.nixlore.dev>
References: <324540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324540#issuecomment-2211647840
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PermissionsStartOnly is long deprecated but this module still uses it

Done.

> i'll also mention [LoadCredential](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#LoadCredential=ID:PATH) as another option here... i think it would work quite well - are you familiar with that?

I've never used it, but have been meaning to. For now, it'd be nice to just fix this broken module.
