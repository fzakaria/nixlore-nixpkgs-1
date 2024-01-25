From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-graphics-compiler: 1.0.15136.4 -> 1.0.15610.11 and some of it's direct dependencies
Date: Thu, 25 Jan 2024 06:42:07 +0000
Message-ID: <283531.c1909446673@nixpkgs.nixlore.dev>
In-Reply-To: <283531@nixpkgs.nixlore.dev>
References: <283531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283531#issuecomment-1909446673
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weren't spirv-headers and spirv-tools already updated by https://github.com/NixOS/nixpkgs/pull/281591? We probably shouldn't be updating them separately from the rest of the Vulkan SDK.
