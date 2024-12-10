From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 10 Dec 2024 23:15:45 +0000
Message-ID: <356831.c2533194741@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#issuecomment-2533194741
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should system-wide license servers be configured using a NixOS module (probably more idiomatic) or by overriding the package?

Having an entry like `programs.matlab.license` would be ideal. Matlab supports the [`MLM_LICENSE_FILE` and `LM_LICENSE_FILE`](https://www.mathworks.com/help/install/ug/network-license-files.html) variables and can be set to a path in the nix store.
