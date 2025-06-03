From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 21:43:23 +0000
Message-ID: <379731.c2937296528@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2937296528
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a patch to remove gnome-keyring.ssh.desktop out of the build process. 

According to what @jtojnar, since `gcr` now provides the same functionality, this should not be an issue whatsoever as it is not used in the upstream package, and simply added to xdg autostart services in the build process.
