From: "madsamjp" <madsamjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: Kea does not behave gracefully without networkd
Date: Sat, 02 Aug 2025 16:23:33 +0000
Message-ID: <396806.c3146593700@nixpkgs.nixlore.dev>
In-Reply-To: <396806@nixpkgs.nixlore.dev>
References: <396806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396806#issuecomment-3146593700
X-GitHub-Login: madsamjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also noticed this issue. I need to manually restart the service for the DHCP server to start working. This is always necessary after a system reboot.
