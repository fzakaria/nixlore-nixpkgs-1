From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Fastfetch] Replace hard coded paths
Date: Fri, 03 May 2024 18:23:28 +0000
Message-ID: <308849.c2093539365@nixpkgs.nixlore.dev>
In-Reply-To: <308849@nixpkgs.nixlore.dev>
References: <308849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308849#issuecomment-2093539365
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fastfetch provided cmake config option [`CUSTOM_PCI_IDS_PATH`](https://github.com/fastfetch-cli/fastfetch/blob/dev/CMakeLists.txt#L81) for `pci.ids` but not for `amdgpu.ids`. I can add one if needed.

Hi thanks for the detailed issue report! 
This should be pretty straightforward to fix. If you could add a config option for the `amdgpu.ids` path that would be great! Many thanks.
