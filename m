From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Thu, 22 Oct 2026 17:21:14 +0000
Message-ID: <374361.c6346863405@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#issuecomment-6346863405
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for packaging this and sorry for the previous summary comments focusing just on the code. One more thing, I think you didn't have to rename the folder, i.e. I would opt for it to stay as `netbox-diode-plugin` or even `netbox-diode` as it's obvious, it's a plugin, being listed under netboxPlugins.
The name in the derivation had to be changed because of PyPi, but we should keep the nice(r) name, `netbox-diode`  IMHO. This should be possible just by renaming the folder back to nixpkgs/pkgs/by-name/ne/netbox/plugins/netbox-diode/ AFAIK. Cheers!
