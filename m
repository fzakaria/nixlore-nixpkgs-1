From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.syncthing-indicator: cannot find syncthing config
Date: Thu, 06 Mar 2025 11:00:45 +0000
Message-ID: <387334.c2703515197@nixpkgs.nixlore.dev>
In-Reply-To: <387334@nixpkgs.nixlore.dev>
References: <387334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387334#issuecomment-2703515197
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a VM (with GNOME enabled and `environment.systemPackages = with pkgs; [ syncthing gnomeExtensions.syncthing-indicator ];`), I was able to get this extension to work by enabling the syncthing user service. 

Can you try this? I think this extension has some rough edges
