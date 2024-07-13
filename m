From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] py-spy: 0.3.14 -> 0.3.14-unstable-2024-02-27; fix build, pin python311
Date: Sat, 13 Jul 2024 09:33:25 +0000
Message-ID: <325422.c2226837225@nixpkgs.nixlore.dev>
In-Reply-To: <325422@nixpkgs.nixlore.dev>
References: <325422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325422#issuecomment-2226837225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325422` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  4 packages failed to build:

- python311Packages.kserve
- python311Packages.kserve.dist
- python312Packages.kserve
- python312Packages.kserve.dist

  5 packages built:

- py-spy
- python311Packages.ray
- python311Packages.ray.dist
- python312Packages.ray
- python312Packages.ray.dist
