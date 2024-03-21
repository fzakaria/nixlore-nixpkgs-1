From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Enable intel-xe-kmd for mesa
Date: Thu, 21 Mar 2024 19:10:05 +0000
Message-ID: <294788.c2013379579@nixpkgs.nixlore.dev>
In-Reply-To: <294788@nixpkgs.nixlore.dev>
References: <294788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294788#issuecomment-2013379579
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the flag doesn't change any ABI so a rebuild isn't forced.

Try overriding `hardware.opengl.package` with mesa with this option and rebooting.
