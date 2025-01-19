From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libretrack
Date: Sun, 19 Jan 2025 07:43:08 +0000
Message-ID: <317043.c2600743062@nixpkgs.nixlore.dev>
In-Reply-To: <317043@nixpkgs.nixlore.dev>
References: <317043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317043#issuecomment-2600743062
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@genga898](https://github.com/genga898) It seems that the problem is in the part of the code responsible for notifications. On Linux, [Desktop Notifications Specification](https://specifications.freedesktop.org/notification-spec/latest/) i is used, and messages are sent via D-Bus (usually libnotify). I will try to compile it manually on NixOS. It is possible that its support requires additional patches.

@proninyaroslav 
I had that issue yesterday but today it builds perfectly well and launches, don't really know what changed. If you are on nixos you could probably try a flake of the pr and let me know if it builds and runs for you. 
` nix build github:genga898/nixpkgs/f575c248410bfe8b0000222370a82eb9df53a9f5#libretrack`.

or 

`nix-build -A libretrack https://github.com/genga898/nixpkgs/archive/f575c248410bfe8b0000222370a82eb9df53a9f5.tar.gz`
