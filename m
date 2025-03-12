From: "RobFisherAtSky" <RobFisherAtSky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package readd request: Logseq
Date: Wed, 12 Mar 2025 12:13:48 +0000
Message-ID: <389011.c2717685914@nixpkgs.nixlore.dev>
In-Reply-To: <389011@nixpkgs.nixlore.dev>
References: <389011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389011#issuecomment-2717685914
X-GitHub-Login: RobFisherAtSky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, this seems to work:

1. Download and extract the Linux zip file from the Logseq Github
2. `nix-shell -p electron`
3. `electron Logseq-linux-x64/resources/app`

It seems to me a Nix package could do that.
