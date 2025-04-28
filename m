From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: 24.07 -> 25.03
Date: Mon, 28 Apr 2025 06:52:08 +0000
Message-ID: <400621.c2834154057@nixpkgs.nixlore.dev>
In-Reply-To: <400621@nixpkgs.nixlore.dev>
References: <400621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400621#issuecomment-2834154057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, when upgrading dpdk it is needed to also necessary the dependent packages i.e. spdk, vpp...
This is best tested using `nixpkgs-review`. Since this has not happen here, I would suggest to revert this update again.
