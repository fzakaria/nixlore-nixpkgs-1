From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option maxCpuCores to limit cpu-usage per backup-job
Date: Sun, 26 May 2024 01:25:58 +0000
Message-ID: <314668.c2131888737@nixpkgs.nixlore.dev>
In-Reply-To: <314668@nixpkgs.nixlore.dev>
References: <314668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314668#issuecomment-2131888737
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about renaming `rcloneConfig` to `environment`

That's probably a good idea. But I'm not sure it's worth a breaking change.

You could add GOMAXPROCS to the example.
