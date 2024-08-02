From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes break emacs-macport build
Date: Fri, 02 Aug 2024 09:49:17 +0000
Message-ID: <331583.c2264998147@nixpkgs.nixlore.dev>
In-Reply-To: <331583@nixpkgs.nixlore.dev>
References: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583#issuecomment-2264998147
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have issues on m1/m3 macs, so it could be a failure on x86 arch. Indeed, this upgrade that runs on x86 darwin failed for me: https://github.com/knl/dotskel/pull/875

On hydra, I found this build as the first one to break: https://hydra.nixos.org/build/267539199
