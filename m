From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: containerd crashes "failed to recover state: failed to get metadata for stored sandbox"
Date: Sat, 22 Mar 2025 20:23:37 +0000
Message-ID: <391969.c2745581317@nixpkgs.nixlore.dev>
In-Reply-To: <391969@nixpkgs.nixlore.dev>
References: <391969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391969#issuecomment-2745581317
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DarkKirb inspired by your comment, I decided to workaround this by switching to Docker as my container runtime by adding the `--docker` flag to my k3s configuration. Thanks for the example snippet for using external containerd -- I think that would be helpful to add to the k3s readme in nixpkgs.
