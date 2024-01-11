From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Thu, 11 Jan 2024 00:05:27 +0000
Message-ID: <273062.c1885954788@nixpkgs.nixlore.dev>
In-Reply-To: <273062@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#issuecomment-1885954788
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this entries (hope it can be useful):
```
spiage@nixos:/boot/loader/entries$ ls
nixos-generation-2064.conf  nixos-generation-2078.conf  nixos-generation-2092.conf  nixos-generation-2106.conf  nixos-generation-2120.conf  nixos-generation-2134.conf  nixos-generation-2148.conf
nixos-generation-2065.conf  nixos-generation-2079.conf  nixos-generation-2093.conf  nixos-generation-2107.conf  nixos-generation-2121.conf  nixos-generation-2135.conf  nixos-generation-2149.conf
nixos-generation-2066.conf  nixos-generation-2080.conf  nixos-generation-2094.conf  nixos-generation-2108.conf  nixos-generation-2122.conf  nixos-generation-2136.conf  nixos-generation-2150.conf
nixos-generation-2067.conf  nixos-generation-2081.conf  nixos-generation-2095.conf  nixos-generation-2109.conf  nixos-generation-2123.conf  nixos-generation-2137.conf  nixos-generation-2151.conf
nixos-generation-2068.conf  nixos-generation-2082.conf  nixos-generation-2096.conf  nixos-generation-2110.conf  nixos-generation-2124.conf  nixos-generation-2138.conf  nixos-generation-2152.conf
nixos-generation-2069.conf  nixos-generation-2083.conf  nixos-generation-2097.conf  nixos-generation-2111.conf  nixos-generation-2125.conf  nixos-generation-2139.conf  nixos-generation-2153.conf
nixos-generation-2070.conf  nixos-generation-2084.conf  nixos-generation-2098.conf  nixos-generation-2112.conf  nixos-generation-2126.conf  nixos-generation-2140.conf  nixos-generation-2154.conf
nixos-generation-2071.conf  nixos-generation-2085.conf  nixos-generation-2099.conf  nixos-generation-2113.conf  nixos-generation-2127.conf  nixos-generation-2141.conf  nixos-generation-2155.conf
nixos-generation-2072.conf  nixos-generation-2086.conf  nixos-generation-2100.conf  nixos-generation-2114.conf  nixos-generation-2128.conf  nixos-generation-2142.conf  nixos-generation-2156.conf
nixos-generation-2073.conf  nixos-generation-2087.conf  nixos-generation-2101.conf  nixos-generation-2115.conf  nixos-generation-2129.conf  nixos-generation-2143.conf  nixos-generation-2157.conf
nixos-generation-2074.conf  nixos-generation-2088.conf  nixos-generation-2102.conf  nixos-generation-2116.conf  nixos-generation-2130.conf  nixos-generation-2144.conf  nixos-generation-2158.conf
nixos-generation-2075.conf  nixos-generation-2089.conf  nixos-generation-2103.conf  nixos-generation-2117.conf  nixos-generation-2131.conf  nixos-generation-2145.conf  nixos-generation-2159.conf
nixos-generation-2076.conf  nixos-generation-2090.conf  nixos-generation-2104.conf  nixos-generation-2118.conf  nixos-generation-2132.conf  nixos-generation-2146.conf  nixos-generation-2160.conf
nixos-generation-2077.conf  nixos-generation-2091.conf  nixos-generation-2105.conf  nixos-generation-2119.conf  nixos-generation-2133.conf  nixos-generation-2147.conf
spiage@nixos:/boot/loader/entries$
```
