From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Tue, 02 Dec 2025 21:17:14 +0000
Message-ID: <419597.c3604009777@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3604009777
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgus Just tried and the segfault is still there when using `--gpus`, even with https://github.com/NixOS/nixpkgs/pull/467116... I'll try to check when I have some time.
