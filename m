From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: leaks build date into metainfo
Date: Mon, 20 May 2024 17:09:06 +0000
Message-ID: <313164.c2120854568@nixpkgs.nixlore.dev>
In-Reply-To: <313164@nixpkgs.nixlore.dev>
References: <313164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313164#issuecomment-2120854568
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I wonder if they'd be open to determining `build_date` based on [`SOURCE_DATE_EPOCH`](https://reproducible-builds.org/docs/source-date-epoch/#meson)
