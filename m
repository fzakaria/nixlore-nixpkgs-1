From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL doesn't work with Nvidia
Date: Wed, 30 Oct 2024 22:17:02 +0000
Message-ID: <325378.c2448562045@nixpkgs.nixlore.dev>
In-Reply-To: <325378@nixpkgs.nixlore.dev>
References: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2448562045
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I needed the combination of open = false and the `nvidia.NVreg_EnableGpuFirmware=0` kernel param.
