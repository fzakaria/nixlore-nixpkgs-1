From: "hrStephane" <hrStephane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on NVIDIA GPU
Date: Sun, 24 Nov 2024 08:12:53 +0000
Message-ID: <342274.c2495865790@nixpkgs.nixlore.dev>
In-Reply-To: <342274@nixpkgs.nixlore.dev>
References: <342274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342274#issuecomment-2495865790
X-GitHub-Login: hrStephane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed for me after re-installing a newer version of nvidia proprietary driver : nvidia-driver-550
I had the same problem on oct 6th (it worker before with older driver version)
