From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivebox: fix build and add singlefile
Date: Sun, 24 Nov 2024 15:18:43 +0000
Message-ID: <358588.c2496055149@nixpkgs.nixlore.dev>
In-Reply-To: <358588@nixpkgs.nixlore.dev>
References: <358588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358588#issuecomment-2496055149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need `pkgs.yt-dlp` for the environment variable later in the code so we can't remove it.

Use `python.pkgs.yt-dlp` for that.
