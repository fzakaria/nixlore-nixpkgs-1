From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option maxCpuCores to limit cpu-usage per backup-job
Date: Sat, 25 May 2024 23:50:35 +0000
Message-ID: <314668.r2079262772@nixpkgs.nixlore.dev>
In-Reply-To: <314668@nixpkgs.nixlore.dev>
References: <314668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314668#pullrequestreview-2079262772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is no need for this option. Just use `rcloneConfig.GOMAXPROCS`.
