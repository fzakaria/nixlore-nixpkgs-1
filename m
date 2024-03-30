From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages_5.mivisionx: fix build
Date: Sat, 30 Mar 2024 22:12:18 +0000
Message-ID: <300257.c2028481039@nixpkgs.nixlore.dev>
In-Reply-To: <300257@nixpkgs.nixlore.dev>
References: <300257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300257#issuecomment-2028481039
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to apply the same fixes to ROCm 6.0, because it looks like that will prevent duplicate work in the future. It seems to be the overall better option, even if I did not test those changes there.

Result of `nixpkgs-review pr 300257` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip

  3 packages built:

- rocmPackages_5.mivisionx (rocmPackages_5.mivisionx-hip)
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-opencl
