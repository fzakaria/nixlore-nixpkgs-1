From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test on aarch64-linux
Date: Sun, 09 Jun 2024 20:17:12 +0000
Message-ID: <318508.c2156770440@nixpkgs.nixlore.dev>
In-Reply-To: <318508@nixpkgs.nixlore.dev>
References: <318508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318508#issuecomment-2156770440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you make sure we have Python 3.12 support? I think sending a patch upstream to replace strtobool usage could be a start.

Done and merged upstream: https://github.com/pytorch/tensordict/pull/807
