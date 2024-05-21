From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Tue, 21 May 2024 22:47:04 +0000
Message-ID: <313440.c2123555167@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2123555167
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Before this gets merged, I would be interested in trying it out. Is there any chance you could tell me what to set as the value for `hardware.nvidia.package` once I've added the branch to my flake inputs? :sweat_smile: )

`config.boot.kernelPackages.nvidiaPackages.beta` I believe
