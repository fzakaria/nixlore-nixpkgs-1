From: "gdw2vs" <gdw2vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima fault when using docker template with go < 1.23.0
Date: Tue, 03 Sep 2024 17:53:36 +0000
Message-ID: <339296.c2327105818@nixpkgs.nixlore.dev>
In-Reply-To: <339296@nixpkgs.nixlore.dev>
References: <339296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339296#issuecomment-2327105818
X-GitHub-Login: gdw2vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something's fishy.  When I build lima with the unstable go v1.23.0 (e.g. `nix-shell -p go_1_23`) I still get the stack trace.  When I build with the go provided by `devbox global add go@1.23.0`, it works.  I would've expected these to be the same derivation.  I have more learning to do.  

It would be helpful if someone running on nixos proper can let me know whether `limactl` is working for them with the docker template.
