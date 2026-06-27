From: "murdos" <murdos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Sat, 27 Jun 2026 20:51:27 +0000
Message-ID: <310505.c4821598844@nixpkgs.nixlore.dev>
In-Reply-To: <310505@nixpkgs.nixlore.dev>
References: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505#issuecomment-4821598844
X-GitHub-Login: murdos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue. Using Claude I was able to fix it by removing the folder `~/.SynologyDrive/SynologyDrive.app/` and relaunching synology-drive.
