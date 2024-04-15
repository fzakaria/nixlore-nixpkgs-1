From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Mon, 15 Apr 2024 04:45:10 +0000
Message-ID: <272353.c2055080098@nixpkgs.nixlore.dev>
In-Reply-To: <272353@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#issuecomment-2055080098
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's include dependency on glib, apparently: https://hydra.nixos.org/build/256292509/nixlog/1/tail

I wonder if it would be best (for the long term) to ensure that they're met, either by `propagatedBuildInputs` or additional flags in `libproxy-1.0.pc`.
