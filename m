From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivebox: fix build and add singlefile
Date: Sun, 24 Nov 2024 15:16:28 +0000
Message-ID: <358588.c2496052853@nixpkgs.nixlore.dev>
In-Reply-To: <358588@nixpkgs.nixlore.dev>
References: <358588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358588#issuecomment-2496052853
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the commit message. We need `pkgs.yt-dlp` for the environment variable later in the code so we can't remove it.
