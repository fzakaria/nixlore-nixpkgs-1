From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: rocksdb as default storage
Date: Mon, 10 Jun 2024 20:27:11 +0000
Message-ID: <315908.c2159223342@nixpkgs.nixlore.dev>
In-Reply-To: <315908@nixpkgs.nixlore.dev>
References: <315908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315908#issuecomment-2159223342
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the option would definitely not ideal, but as stalwart itself is not very stable yet, i personally would be fine in having breaking changes in the module, when its easier to migrate for the user(s).
 
but thx for the feedback. Ill try a bit more around, possibly i get it working anyways with the upstream (so nixpkgs) module.

edit: i gave up a export/import, started on a clean installation and migrated my mails away to a temporary server via imapsync which worked fine.
I assume that stalwart was not happy, as the config between the old server (0.7.X with custom module) and new server (0.8.1 with nixpkgs module) was somehow not happy, it was always complaining about storage settings on re-importing. Not sure what exactly was wrong and i gave up at some point.

Now the nixpkgs module works fine with some tweaks (that also have been pointed out here).
