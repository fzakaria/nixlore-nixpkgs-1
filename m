From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-rs: 0.1.5 -> 0.2.0
Date: Sun, 28 Jul 2024 09:14:08 +0000
Message-ID: <330596.c2254413690@nixpkgs.nixlore.dev>
In-Reply-To: <330596@nixpkgs.nixlore.dev>
References: <330596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330596#issuecomment-2254413690
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[glepage@build01:~]$ nix run github:GaetanLepage/nixpkgs/speedtest-rs#speedtest-rs
Retrieving speedtest.net configuration...
Retrieving speedtest.net server list...
Testing from Hetzner Online (65.21.139.242)...
Selecting best server based on latency...
Hosted by Valoo (Helsinki) [0.31 km]: 2.749 ms
Testing download speed................................................................................
Download: 784.80 Mbit/s
Testing upload speed....................................................................................................
Upload: 470.21 Mbit/s
WARNING: This tool may not be accurate for high bandwidth connections! Consider using a socket-based client alternative.
```
