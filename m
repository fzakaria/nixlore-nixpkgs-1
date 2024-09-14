From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-550.78
Date: Sat, 14 Sep 2024 17:32:51 +0000
Message-ID: <341844.c2351075413@nixpkgs.nixlore.dev>
In-Reply-To: <341844@nixpkgs.nixlore.dev>
References: <341844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341844#issuecomment-2351075413
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2271777269

Essentially since the stable branches tends to have older drivers they become incompatible with the newest kernels. You can copy newer driver details from the unstable branch or downgrade the linux kernel version to fix it.
