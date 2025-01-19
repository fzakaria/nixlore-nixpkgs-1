From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: make preStart conditional
Date: Sun, 19 Jan 2025 08:57:59 +0000
Message-ID: <374981.c2600765618@nixpkgs.nixlore.dev>
In-Reply-To: <374981@nixpkgs.nixlore.dev>
References: <374981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374981#issuecomment-2600765618
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is the modify the `preStart` script to check for a bare repository (`git rev-parse --is-bare-repository`) before `git init`. However, maybe there are other use cases where you do not want to always run `git init` so this option serves those purposes as well.
