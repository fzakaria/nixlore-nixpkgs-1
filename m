From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 20 Sep 2024 16:34:57 +0000
Message-ID: <341596.c2364107202@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2364107202
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I convince you to name the attribute `zfsLatestCompatibleKernelRollercoaster` instead, basically the trainings-wheel free version?
I use it to build installer images and I want the latest kernel if possible to have better hardware support. Also newer kernel generally have less known security vulnerabilities because not everything gets backported.
