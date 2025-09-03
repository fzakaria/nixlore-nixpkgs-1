From: "jfreuden" <jfreuden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on AMD GPU
Date: Wed, 03 Sep 2025 08:20:02 +0000
Message-ID: <294143.c3248188696@nixpkgs.nixlore.dev>
In-Reply-To: <294143@nixpkgs.nixlore.dev>
References: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3248188696
X-GitHub-Login: jfreuden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Using the `steam-run` hint from @qwertychouskie and strace, I was able to fix this on my machine by adding `libdrm` to the `missioncenter-magpie` wrapper in `package.nix`. Still new to NixOS, Are there any considerations to making this modification? Also, is there a possibility this would resolve the reports of similar issues for Nvidia GPU's?
