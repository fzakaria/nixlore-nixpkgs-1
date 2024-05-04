From: "CarterLi" <CarterLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Fastfetch] Replace hard coded paths
Date: Sat, 04 May 2024 02:19:20 +0000
Message-ID: <308849.c2093962376@nixpkgs.nixlore.dev>
In-Reply-To: <308849@nixpkgs.nixlore.dev>
References: <308849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308849#issuecomment-2093962376
X-GitHub-Login: CarterLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Hi thanks for the detailed issue report! This should be pretty straightforward to fix. If you could add a config option for the `amdgpu.ids` path that would be great! Many thanks.

[Done](https://github.com/fastfetch-cli/fastfetch/commit/a4cace476517dc6308e3e931da6174c57582d24d).

`cmake -DCUSTOM_PCI_IDS_PATH=/path/to/pci.ids -DCUSTOM_AMDGPU_IDS_PATH=/path/to/amdgpu.ids`
