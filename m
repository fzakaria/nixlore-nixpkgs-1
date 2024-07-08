From: "Layer-09" <Layer-09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nyx
Date: Mon, 08 Jul 2024 06:30:28 +0000
Message-ID: <318027.c2213136227@nixpkgs.nixlore.dev>
In-Reply-To: <318027@nixpkgs.nixlore.dev>
References: <318027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318027#issuecomment-2213136227
X-GitHub-Login: Layer-09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Tor Metrics](https://metrics.torproject.org/rs.html) and [TorMap](https://tormap.org) provide an easy way to find details about your relay, though not to the extent of a monitoring application such as nyx.

If you're interested in seeing details per session, you may use **systemctl status tor.service** to see the total of internet data you contributed (e.g. 60GB) until that moment. The internet panel in **btop** allows you to see how much data you contribute per second.

Other than that, there is **Wireshark** if you want to analyze internet traffic thoroughly, @iblech.
