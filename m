From: "BenjaminPalko" <BenjaminPalko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam unable to start (Failed to create symlink 18)
Date: Thu, 11 Jul 2024 16:21:12 +0000
Message-ID: <326336.c2223357081@nixpkgs.nixlore.dev>
In-Reply-To: <326336@nixpkgs.nixlore.dev>
References: <326336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326336#issuecomment-2223357081
X-GitHub-Login: BenjaminPalko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first run of steam was interrupted during updating which may have corrupted data, steam was also used through systemPackages the first time around.

After running `rm -rf .local/share/Steam` and running steam again, it downloaded updates and was able to start.
