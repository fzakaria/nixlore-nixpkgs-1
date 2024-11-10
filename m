From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on NVIDIA GPU
Date: Sun, 10 Nov 2024 10:33:29 +0000
Message-ID: <342274.c2466679119@nixpkgs.nixlore.dev>
In-Reply-To: <342274@nixpkgs.nixlore.dev>
References: <342274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342274#issuecomment-2466679119
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it with setting `nixpkgs.config.cudaSupport = true` either globally or using overlay for this package
