From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Sun, 05 Jan 2025 09:48:37 +0000
Message-ID: <365718.c2571566593@nixpkgs.nixlore.dev>
In-Reply-To: <365718@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#issuecomment-2571566593
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only see the targets `dist_cuda_v11` and `dist_cuda_v12`, no `dist_cuda`.

Thanks, I tweaked the target name and now it works with `cudaSupport`.
