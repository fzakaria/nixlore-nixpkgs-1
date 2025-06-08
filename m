From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Sun, 08 Jun 2025 20:19:14 +0000
Message-ID: <409007.c2954259846@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#issuecomment-2954259846
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just did with no issues on x86_64-linux. Using `nixpkgs-review pr 409007` and then just running `harlequin`.

I hope you meant you ran `./results/harlequin-x86_64-linux/bin/harlequin` - otherwise you are running something else. Also, are you sure no `PYTHON` related environment variables are exposed to the `nixpkgs-review shell?
