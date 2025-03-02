From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5.clr: fix dangling symlink
Date: Sun, 02 Mar 2025 22:19:47 +0000
Message-ID: <386487.c2692937159@nixpkgs.nixlore.dev>
In-Reply-To: <386487@nixpkgs.nixlore.dev>
References: <386487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386487#issuecomment-2692937159
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to verify what's supposed to be in the file in the official rocm-hip 5.7.3 package it's a broken symlink there too :sweat_smile:

https://repo.radeon.com/rocm/apt/5.7.3/pool/main/h/hip-dev/hip-dev_5.7.31921.50703-116~22.04_amd64.deb  
opt/rocm-5.7.3/hip/bin/.hipVersion points to opt/rocm-5.7.3/bin/.hipVersion which isn't there. Might be getting created in another package.
