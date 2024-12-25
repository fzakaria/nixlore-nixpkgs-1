From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `networking.hostName` requires reboot
Date: Wed, 25 Dec 2024 16:21:51 +0000
Message-ID: <363368.c2561943344@nixpkgs.nixlore.dev>
In-Reply-To: <363368@nixpkgs.nixlore.dev>
References: <363368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363368#issuecomment-2561943344
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually? My way to go so far in ubuntu/debian: Set new hostname and call `systemctl restart hostname.service`. I also usually deployed my servers using ansible, with a final fix-whatever-I-missed-in-ansible-reboot. So, I'm not really sure (yet) if that actually has the desired effect. 

I'm going to spin up a fresh ubuntu instance later to test this.

It will probably have side-effects on software reading the hostname on startup. Like databases in a cluster, redis, k3s, etcd and so on.
