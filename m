From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio: fails to launch
Date: Mon, 12 May 2025 17:33:52 +0000
Message-ID: <406473.c2873402838@nixpkgs.nixlore.dev>
In-Reply-To: <406473@nixpkgs.nixlore.dev>
References: <406473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406473#issuecomment-2873402838
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted back to the nixpkgs from 5-08 and it works again, both in my dev shell and with `nix-shell -p rstudio`. I believe it is related to the NVIDIA or the Wayland upgrades. I'll try the upgrade again tomorrow (need to get some work done now), and re-open this if I have the problem again, together with the details you specified. Thank you very much.
