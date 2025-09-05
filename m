From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Fri, 05 Sep 2025 17:05:08 +0000
Message-ID: <371556.c3259154264@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3259154264
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Despite having an Intel Wifi 6E card, 5Ghz toggle is not selectable.

I also take a look at their early release a month ago. This seems to be known issue: https://community.ui.com/releases/WiFiman-Desktop-1-1-5/46942cb1-dddd-4aed-8dda-ecf5d33004a1

EA 1.1.5

Overview

WiFiman Desktop 1.1.5 improves the overall app performance and stability for all supported platforms.
Bugfixes

    Fixed an issue where WiFi networks in the 5GHz band were not visible on some Linux devices.

Known issues

    Linux scanning results for 6GHz networks may show incorrect channel widths due to OS or WiFi adapter driver limitations.

EA 1.2.5

Overview

WiFiman Desktop 1.2.5 improves the overall app performance and stability for all supported platforms.
Improvements

    Added support for additional languages.
    Added the Speed page that allows users to run Speed Tests.
    Added the Signal page.
    Improved Teleport connection resiliency.
    Improved WiFi scan graphs for better signal visibility.
    Improved application system resource usage.

Known issues

    Linux scanning results for 6GHz networks may show incorrect channel widths due to OS or WiFi adapter driver limitations.
