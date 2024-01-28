From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding doesn't seem to relink pipewire-pulse service/socket files
Date: Sun, 28 Jan 2024 19:33:45 +0000
Message-ID: <284600.c1913699041@nixpkgs.nixlore.dev>
In-Reply-To: <284600@nixpkgs.nixlore.dev>
References: <284600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284600#issuecomment-1913699041
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are not supposed to manually `systemctl enable --user` those services, the correct symlinks are created in `/etc/systemd/user`, which is managed by NixOS. We should be communicating this better, probably, but it's not trivial.
