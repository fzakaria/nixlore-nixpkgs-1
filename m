From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.syncthing-indicator: cannot find syncthing config
Date: Wed, 05 Mar 2025 17:48:57 +0000
Message-ID: <387334.c2701658454@nixpkgs.nixlore.dev>
In-Reply-To: <387334@nixpkgs.nixlore.dev>
References: <387334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387334#issuecomment-2701658454
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be useless info, but years ago I looked into a GNOME extension for syncthing and found it only supported user services, whereas on NixOS syncthing is typically run as a system service. So it might not be looking for `syncthing` in $PATH, but a systemd user service named `syncthing`?
