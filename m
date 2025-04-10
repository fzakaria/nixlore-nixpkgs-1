From: "oomfiee" <oomfiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Thu, 10 Apr 2025 10:16:51 +0000
Message-ID: <397333.c2792261751@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2792261751
X-GitHub-Login: oomfiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! Is there anything lost by not being able to read that file in /etc it installs? (Worst case it could be linked there in NixOS at least by making a programs.mpv module)

it would be nice to have that as well since u need use env.etc to have all of files (mpv.conf, input.conf, etc..) in /etc
