From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: 1.8.9-3-20240619 -> 1.8.9-3-20240625
Date: Sat, 04 Jan 2025 13:08:40 +0000
Message-ID: <323852.c2571283726@nixpkgs.nixlore.dev>
In-Reply-To: <323852@nixpkgs.nixlore.dev>
References: <323852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323852#issuecomment-2571283726
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that indeed doesn't work. Some JavaScript plugins can be updated, as these are put in the home directories, but otherwise the updates are not working. I also have to delete checksums. PixInsight tries to verify integrity of some  files using these checksums and that only works if it is installed to /opt. I'm faking /opt via bubble wrap. Previous versions still allowed different installation prefixes.

And yes, I sometimes use it on NixOS. :)
