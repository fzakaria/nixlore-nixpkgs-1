From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.5.0 -> 1.6.0
Date: Tue, 30 Apr 2024 12:34:54 +0000
Message-ID: <306546.c2085213605@nixpkgs.nixlore.dev>
In-Reply-To: <306546@nixpkgs.nixlore.dev>
References: <306546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306546#issuecomment-2085213605
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it appears that the build itself is now broken on Darwin. I am trying to find a solution, but I am not sure I will have enough time to get it resolved today.

```
warning: karabiner-driverkit@0.1.3: In file included from c_src/driverkit.cpp:1:
warning: karabiner-driverkit@0.1.3: c_src/driverkit.hpp:28:14: fatal error: 'virtual_hid_device_driver.hpp' file not found
warning: karabiner-driverkit@0.1.3:     #include "virtual_hid_device_driver.hpp"
warning: karabiner-driverkit@0.1.3:              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: karabiner-driverkit@0.1.3: 1 error generated.
```
