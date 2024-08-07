From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 07 Aug 2024 16:57:41 +0000
Message-ID: <332612.r2225724616@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#pullrequestreview-2225724616
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this, @AndersonTorres, I think the addition of `installBin` makes much sense 👍 
Several packages that I've come across  install their binaries differently, mostly `mkdir` with `cp` or `mv` or `install`. This PR would help to consolidate this.

I haven't had much exposure to nixpkgs internals so please take this approval with a grain of salt 🙂

Reviewed-by: afh <afh@users.noreply.github.com>
