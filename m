From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: archivebox on NixOS 24.11
Date: Sat, 23 Nov 2024 23:35:50 +0000
Message-ID: <358580.c2495692128@nixpkgs.nixlore.dev>
In-Reply-To: <358580@nixpkgs.nixlore.dev>
References: <358580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358580#issuecomment-2495692128
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed this in #358588. It seems related to `yt-dlp` appearing both in `python.pkgs` and globally but I'm not 100% sure why that broke in 24.11.
