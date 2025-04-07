From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild{-ng,}: Don't eval nixos closure before validating image variants.
Date: Mon, 07 Apr 2025 08:06:51 +0000
Message-ID: <395148.c2782382899@nixpkgs.nixlore.dev>
In-Reply-To: <395148@nixpkgs.nixlore.dev>
References: <395148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395148#issuecomment-2782382899
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failures on ofborg are a bit confusing to me.

The aarch64-darwin builder doesn't seem to have a aarch64-linux builder, such as a linux vm, available? I do have one locally and can't reproduce the failure with it. 

The aarch64-linux failure might be a flaky test? I can't reproduce the bad file descriptor either on aarch64-linux.
