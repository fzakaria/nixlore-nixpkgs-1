From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Thu, 20 Jun 2024 16:45:39 +0000
Message-ID: <321297.c2181125463@nixpkgs.nixlore.dev>
In-Reply-To: <321297@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#issuecomment-2181125463
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should already have OpenCL via Rusticl, though I'm not sure how the performance compares. But we should definitely not subject people to the trainwreck that is ROCm by default.

Ok. I have not much insights on the state of amd gpus, but I am open to use a different opencl implementation by default.
