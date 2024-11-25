From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/aria2: allow fine tuning download file permissions
Date: Mon, 25 Nov 2024 16:46:59 +0000
Message-ID: <359045.c2498529520@nixpkgs.nixlore.dev>
In-Reply-To: <359045@nixpkgs.nixlore.dev>
References: <359045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359045#issuecomment-2498529520
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me know if you think UMask example and suggestion should be `0007`, which matches the intention of `downloadDirPermission` better. `0002` is a compromise between systemd default and what (I think) we want. I use `0007` in my own config though.
