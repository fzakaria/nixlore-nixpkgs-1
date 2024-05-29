From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoolerControl v1.2.2: daemon does not detect the nvidia proprietary drivers.
Date: Wed, 29 May 2024 13:15:41 +0000
Message-ID: <315594.c2137391066@nixpkgs.nixlore.dev>
In-Reply-To: <315594@nixpkgs.nixlore.dev>
References: <315594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315594#issuecomment-2137391066
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I manually stop the systemd process and start `sudo coolercontrold` it detects the requested binaries correctly

Oh sorry, I thought that read "restart coolercontrold".

> I am on beta drivers, but as per your code block, you pull in the stable ones... Could that be the distinguishing factor?

Maybe.

> In which case, maybe it might be better if it pulled in the field `hardware.nvidia.package` rather than hardcode to stable drivers?

*Likely*.
