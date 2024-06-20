From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Thu, 20 Jun 2024 16:42:40 +0000
Message-ID: <321297.c2181120466@nixpkgs.nixlore.dev>
In-Reply-To: <321297@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#issuecomment-2181120466
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should already have OpenCL via Rusticl, though I'm not sure how the performance compares. But we should definitely not subject people to the trainwreck that is ROCm by default.
