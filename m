From: "TafkaMax" <TafkaMax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Nautilus not recognizing hardware keys for SFTP.
Date: Tue, 10 Jun 2025 09:46:08 +0000
Message-ID: <304647.c2958421185@nixpkgs.nixlore.dev>
In-Reply-To: <304647@nixpkgs.nixlore.dev>
References: <304647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304647#issuecomment-2958421185
X-GitHub-Login: TafkaMax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates on this? For me it was working with 24.11 update and update to 25.05 it says permission denied in Nautilus.

EDIT:

Might be related to this. https://discourse.nixos.org/t/gpg-ssh-gnome-keyring-recommendation/48647/8

It seems I fixed this issue previously using this: https://www.reddit.com/r/yubikey/comments/17u9tjj/gnome_nautilus_files_other_locations_support_with/

Seems a new way to configure is needed for the overlay. https://discourse.nixos.org/t/disable-ssh-agent-from-gnome-keyring-on-gnome/28176/6

For me the new 25.05 format in the last post worked to disable the ssh-agent that gnome-keyring spawns.
