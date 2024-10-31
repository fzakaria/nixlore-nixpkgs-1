From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: do not use open-watcom-bin
Date: Thu, 31 Oct 2024 14:35:53 +0000
Message-ID: <352610.c2450047236@nixpkgs.nixlore.dev>
In-Reply-To: <352610@nixpkgs.nixlore.dev>
References: <352610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352610#issuecomment-2450047236
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve merged the other fix, but it’d be good to get this in since otherwise https://github.com/NixOS/nixpkgs/pull/352608 will stop VirtualBox and the OVA being built on Hydra.
