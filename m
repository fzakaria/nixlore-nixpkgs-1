From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewall.service failure on upgrade
Date: Mon, 23 Sep 2024 16:14:09 +0000
Message-ID: <343533.c2368755654@nixpkgs.nixlore.dev>
In-Reply-To: <343533@nixpkgs.nixlore.dev>
References: <343533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343533#issuecomment-2368755654
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It returns `CONFIG_IP_NF_MATCH_RPFILTER=m`.

Only one of the systems affected has openiscsi enabled, and one of the others is already running 6.6, but I can try unstable on one of them tomorrow.
