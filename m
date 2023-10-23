From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kismet: 2022-08 -> 2023-07. disable coconut.
Date: Mon, 23 Oct 2023 01:30:14 +0000
Message-ID: <262454.r1691571557@nixpkgs.nixlore.dev>
In-Reply-To: <262454@nixpkgs.nixlore.dev>
References: <262454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262454#pullrequestreview-1691571557
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@hughobrien this makes sense give the current limitation with the wifi coconut. I can confirm that its indeed disabled now from the build log:

```
kismet>             ADSB Proxy: yes
kismet>          bladeRF-wiphy: no (bladeRF support not enabled)
kismet>      Hak5 WiFi Coconut: no (Hak5 WiFi Coconut support not enabled)
kismet>  lm-sensors monitoring: no (will not be able to monitor system temperature, etc)
kismet>         Built-in Debug: yes - Full debug info available on crash, using unwind
```

Would you mind splitting up this commit into 2 commits? One for the version bump and the other for the configure flag so its aligns with the contributing guidelines: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
