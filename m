From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 04:25:54 +0000
Message-ID: <368739.c2564608586@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564608586
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umm this is again unexpected but maybe expected i suppose

```
sudo btrfs balance start /
[sudo] password for Kihsir: 
WARNING:

	Full balance without filters requested. This operation is very
	intense and takes potentially very long. It is recommended to
	use the balance filters to narrow down the scope of balance.
	Use 'btrfs balance start --full-balance' option to skip this
	warning. The operation will start in 10 seconds.
	Use Ctrl-C to stop it.
10 9 8 7 6 5 4 3 2 1
Starting balance without any filters.
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail
```

If i remember correctly this is the command..
Am i doing it wrongly?
