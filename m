From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM + GNOME crashes after 20 seconds with autologin, systemd initrd, and plymouth enabled.
Date: Tue, 13 Aug 2024 15:23:58 +0000
Message-ID: <309190.c2286524489@nixpkgs.nixlore.dev>
In-Reply-To: <309190@nixpkgs.nixlore.dev>
References: <309190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309190#issuecomment-2286524489
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not filed an upstream report yet. I haven't worked on this issue in some time now, unfortunately.

The patch is not acceptable for actual use in nixpkgs. I do not want us using something when we don't know why it works.
