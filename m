From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 22 Dec 2024 23:57:18 +0000
Message-ID: <367370.c2558665114@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2558665114
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this error in my logs with IPv6 disabled (`ipv6.disable=1` and `net.ipv6.conf.all.disable_ipv6=1` sysctl), but my wireguard tunnels work fine:

```
(udev-worker)[584]: wg0: Process '/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh -c 'echo 0 > /proc/sys/net/ipv6/conf/wg0/use_tempaddr'' failed with exit code 1.
```

I think some of your other errors are more likely to be the cause.
