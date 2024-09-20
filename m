From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Fri, 20 Sep 2024 20:36:14 +0000
Message-ID: <336992.c2364581452@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#issuecomment-2364581452
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this work. I have been using https://github.com/mirrexagon/nixpkgs-esp-dev in the past and that has worked well for me, but having this a bit more upstreamed into nixpkgs is nice.

I intend to test this out, but one sidenote already: If you add a package, in the "by-name" directory, you do not need to add it anymore to the "all-packages.nix" file, as it will be imported automatically.

Also be aware, that I have also packed Espressifs fork of qemu here: https://github.com/nagy/nur-packages/blob/master/pkgs/by-name/qe/qemu-esp32/package.nix

Maybe after this PR is merged, we can also get this upstreamed, as it is also worked well to test out ESP32 devices.
