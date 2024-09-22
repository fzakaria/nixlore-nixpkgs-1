From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{bcache,lvm}: enable when using systemd in stage 1 initrd
Date: Sun, 22 Sep 2024 17:08:23 +0000
Message-ID: <343760.c2366877783@nixpkgs.nixlore.dev>
In-Reply-To: <343760@nixpkgs.nixlore.dev>
References: <343760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343760#issuecomment-2366877783
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure but I don't think there is `boot.initrd.swraid.enable`?

`bcache` is pretty straightforward like this.
