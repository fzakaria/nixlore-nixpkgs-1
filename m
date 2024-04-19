From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Blender with CUDA
Date: Fri, 19 Apr 2024 23:00:45 +0000
Message-ID: <303489.c2067375551@nixpkgs.nixlore.dev>
In-Reply-To: <303489@nixpkgs.nixlore.dev>
References: <303489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303489#issuecomment-2067375551
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot replicate on latest nixos-unstable ([66adc1e](https://github.com/NixOS/nixpkgs/commit/66adc1e47f8784803f2deb6cacd5e07264ec2d5c)). Fixed in (I believe) #302845.

That's right. I can confirm that Blender 4.1 builds fine now with Cuda support on latest version of nixpkgs unstable.
