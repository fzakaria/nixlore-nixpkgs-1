From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] slurm: 23.02.6.1 -> 23.11.0.1
Date: Sun, 24 Dec 2023 16:52:53 +0000
Message-ID: <271865.c1868557231@nixpkgs.nixlore.dev>
In-Reply-To: <271865@nixpkgs.nixlore.dev>
References: <271865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271865#issuecomment-1868557231
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `23.11.0` we can update the systemd services to `Type = "notify"`

I did try that, but it does not seem to work out of the box. I would rather update Slurm first and fix the module later in another PR. It currently works just fine with forking.
