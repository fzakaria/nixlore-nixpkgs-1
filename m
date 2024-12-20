From: "Joseph-DiGiovanni" <Joseph-DiGiovanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spacenavd service not enabled despite being enabled in config
Date: Fri, 20 Dec 2024 01:35:16 +0000
Message-ID: <366684.c2556087715@nixpkgs.nixlore.dev>
In-Reply-To: <366684@nixpkgs.nixlore.dev>
References: <366684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366684#issuecomment-2556087715
X-GitHub-Login: Joseph-DiGiovanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to start automatically as intended when I manually add `systemd.services.spacenavd.wantedBy = [ "graphical.target" ];` to my config, even though the unit file already contains the same. Is this requirement expected behavior?
