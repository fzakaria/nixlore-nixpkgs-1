From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sun, 21 Jan 2024 10:16:53 +0000
Message-ID: <275195.c1902582492@nixpkgs.nixlore.dev>
In-Reply-To: <275195@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#issuecomment-1902582492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmplt I have fixed `python311Packages.mujoco` for `aarch64-linux`.
The dependencies were linked to a folder that was hard-coded to contain `x86_64` in its name.
I have made it automatically named depending on the CPU arch.

However, the main `mujoco` library is broken on `darwin` as it can't find the `glfw3` library.
