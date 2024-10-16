From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkvtoolnix
Date: Wed, 16 Oct 2024 06:05:21 +0000
Message-ID: <348851.c2415809796@nixpkgs.nixlore.dev>
In-Reply-To: <348851@nixpkgs.nixlore.dev>
References: <348851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348851#issuecomment-2415809796
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find an issue upstream, but it does look like it is one: media_player.cpp is using `qDebug()` without including it, unlike all other files that do. I'm not sure what caused it, though.
