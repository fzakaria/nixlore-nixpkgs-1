From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Sun, 02 Jun 2024 15:05:50 +0000
Message-ID: <315874.c2143892128@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#issuecomment-2143892128
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Would love to see this patch in 24.05 too since it's also broken there. 

Also, have you checked other authentication modes such as fingerprint and smartcard? 

I don't think these should cause any problems. Arch seems to run this just fine.

https://gitlab.gnome.org/GNOME/gdm/-/blob/main/data/pam-arch/gdm-fingerprint.pam#L10
https://gitlab.gnome.org/GNOME/gdm/-/blob/main/data/pam-arch/gdm-smartcard.pam#L10
