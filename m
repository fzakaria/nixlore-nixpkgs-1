From: "alexandrucaraus" <alexandrucaraus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Thu, 05 Mar 2026 20:54:27 +0000
Message-ID: <361163.c4007723892@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-4007723892
X-GitHub-Login: alexandrucaraus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the above ^^, the Gnome RDP setup from nixos wiki, and the key setup from Gnome Project and it didn't work.
The service was failing to start for some reason, didn't go into deps, but the LLM adviced me to setup keys in the /var/lib/gnome-remote-desktop instead of my users home folder like it was shown on the Gnome Wiki, and also change the ownership to the gnome-remote-desktop user of those files, the rest is the same. And only that worked for me. What is finiky the way the way i need to change the password, need to find a better way to do that, though a custom script or something.
