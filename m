From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.vulkan_beta: 550.40.79 -> 550.40.80
Date: Sat, 23 Nov 2024 20:30:59 +0000
Message-ID: <358235.c2495646406@nixpkgs.nixlore.dev>
In-Reply-To: <358235@nixpkgs.nixlore.dev>
References: <358235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358235#issuecomment-2495646406
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a function that converts patches between proprietary and open drivers, which should fix some older drivers.

However the 6.12 kernel requires a bunch of fixes to get latest/vulkan_beta working, so I've marked it as broken for now.
